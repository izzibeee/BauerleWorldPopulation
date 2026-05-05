# Check that input country is on the list

test_that('Countries not on the list produce error',{
  expect_error(CountryPopulation("Seborgia"))
  expect_error(CountryPopulation("Sealand"))
  expect_error(CountryPopulation("Molossia"))

})
