-- Skript för att skapa email draftar för borttagning av personuppgifter
-- Kör detta script i Script Editor eller från Terminal med: osascript scriptnamn.scpt

-- HÅRDKODADE UPPGIFTER (ändra dessa eller lämna tomma för att få prompter)
property hardcodedName : "" -- Sätt till "" för att få prompt
property hardcodedPersonNumber : "" -- Sätt till "" för att få prompt  
property hardcodedAddress : "" -- Sätt till "" för att få prompt
property hardcodedEmail : "" -- Din email-adress, sätt till "" för att få prompt

-- Funktion för att få input från användaren
on getInput(promptText, defaultValue)
	if defaultValue is not "" then
		return defaultValue
	else
		return text returned of (display dialog promptText default answer "")
	end if
end getInput

-- Huvudfunktion
on run
	try
		-- Samla in användaruppgifter
		set userName to getInput("Ange ditt fullständiga namn:", hardcodedName)
		set personNumber to getInput("Ange ditt personnummer (ÅÅÅÅMMDD-XXXX):", hardcodedPersonNumber)
		set userAddress to getInput("Ange din fullständiga adress:", hardcodedAddress)
		set userEmail to getInput("Ange din email-adress:", hardcodedEmail)
		
		-- Visa bekräftelse
		set confirmMessage to "Skapar draftar med följande uppgifter:" & return & return & ¬
			"Namn: " & userName & return & ¬
			"Personnummer: " & personNumber & return & ¬
			"Adress: " & userAddress & return & ¬
			"Email: " & userEmail & return & return & ¬
			"Fortsätt?"
		
		display dialog confirmMessage buttons {"Avbryt", "Fortsätt"} default button "Fortsätt"
		
		-- Lista över email-destinationer och mallar
		set emailData to {¬
			{recipient:"kundservice@ratsit.se", subject:"Begäran om radering av personuppgifter enligt GDPR artikel 17", template:"ratsit"}, ¬
			{recipient:"info@birthday.se", subject:"Begäran om borttagning från publika sök", template:"birthday"}, ¬
			{recipient:"info@upplysning.se", subject:"Begäran om radering av personuppgifter enligt GDPR", template:"upplysning"}, ¬
			{recipient:"kundservice@merinfo.se", subject:"Begäran om radering av personuppgifter", template:"merinfo"} ¬
		}
		
		-- Skapa draftar
		repeat with emailInfo in emailData
			set emailContent to getEmailTemplate(userName, personNumber, userAddress)
			createEmailDraft(recipient of emailInfo, subject of emailInfo, emailContent, userEmail)
		end repeat
		
		-- Visa slutmeddelande
		display dialog "✅ Alla email-draftar har skapats i Mail.app!" & return & return & ¬
			"Nästa steg:" & return & ¬
			"1. Öppna Mail.app och kontrollera draftarna" & return & ¬
			"2. För Hitta.se och Eniro.se: Använd BankID på deras webbplatser" & return & ¬
			"3. För Mrkoll.se: Använd webbformuläret på deras hemsida" & return & ¬
			"4. För Google: Använd deras formulär för borttagning av sökträffar" buttons {"OK"} default button "OK"
		
	on error errorMessage
		display dialog "❌ Fel uppstod: " & errorMessage buttons {"OK"} default button "OK"
	end try
end run

-- Funktion för att skapa email draft
on createEmailDraft(recipientEmail, emailSubject, emailBody, senderEmail)
	tell application "Mail"
		set newMessage to make new outgoing message with properties {¬
			subject:emailSubject, ¬
			content:emailBody, ¬
			sender:senderEmail}
		
		tell newMessage
			make new to recipient at end of to recipients with properties {address:recipientEmail}
			-- Disable signature by setting message signature to missing value
			set message signature to missing value
		end tell
		
		-- Spara som draft
		save newMessage
	end tell
end createEmailDraft

-- Funktion för att generera email-mall (universal för alla företag)
on getEmailTemplate(userName, personNumber, userAddress)
	return "Hej!" & return & return & ¬
		"Jag vill härmed utöva min rätt till radering med stöd av artikel 17 i dataskyddsförordningen (GDPR)." & return & return & ¬
		"Mina personuppgifter:" & return & ¬
		"- Fullständigt namn: " & userName & return & ¬
		"- Personnummer: " & personNumber & return & ¬
		"- Adress: " & userAddress & return & return & ¬
		"Jag begär att alla personuppgifter som är kopplade till mig tas bort från era databaser och webbplatser. Detta innebär att ingen person ska kunna se information om mig, inklusive rättsliga dokument och andra uppgifter kopplade till mitt namn och personnummer, i er tjänst." & return & return & ¬
		"Jag vill även att ni, så långt det är möjligt, uppgiftsminimerar och raderar de uppgifter ni håller om mig internt." & return & return & ¬
		"Ni kan hitta information om era skyldigheter som personuppgiftsansvarig på Integritetsskyddsmyndighetens webbplats (www.imy.se)." & return & return & ¬
		"Jag ser fram emot ert svar på min begäran om radering så snart som möjligt, senast inom en månad." & return & return & ¬
		"Ni får gärna kontakta mig om ni har några frågor." & return & return & ¬
		"Med vänliga hälsningar" & return & userName
end getEmailTemplate