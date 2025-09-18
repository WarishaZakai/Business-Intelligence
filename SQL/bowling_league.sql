Use bowling_league;

SELECT DISTINCT BowlerCity
FROM Bowlers
ORDER BY  BowlerCity;

SELECT concat(BowlerFirstName, " ", BowlerMiddleInit, " ", BowlerLastName) As Name, BowlerAddress, concat(BowlerCity, ",", BowlerState) As CityAndState, BowlerZip, BowlerPhoneNumber
FROM Bowlers
Order By BowlerZip;

SELECT TeamID, concat(BowlerFirstName, " ", BowlerLastName) As Bowler
FROM Bowlers;

SELECT Tournaments.TourneyID, Tourney_Matches.MatchID
FROM Tournaments LEFT JOIN Tourney_Matches ON Tournaments.TourneyID = Tourney_Matches.TourneyID
WHERE Tourney_Matches.MatchID IS NULL;