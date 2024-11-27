import unittest
import requests
import os 

# gets the enc variable from the gitlab ci
test_url = os.getenv("JOB_VAR_TEST_URL", "http://127.0.0.1:80")

class TestSpellChecker(unittest.TestCase):
    """Testing class for the unit tests"""

    def test_count_palindrome_v1_valid_string(self):
        url = f"{test_url}/api/v1/count-palindrome/hello_world hannah"
        response = requests.get(url)

        self.assertEqual(response.status_code, 200)

        json_data = response.json()
        
        self.assertEqual(json_data["error"], False)
        self.assertEqual(json_data["string"], "Responce contains palindromes")
        self.assertEqual(json_data["answer"], 1)


    def test_count_palindrome_v1_valid_string_no_fullstops(self):
        url = f"{test_url}/api/v1/count-palindrome/hello_world"
        response = requests.get(url)

        self.assertEqual(response.status_code, 200)

        json_data = response.json()
        
        self.assertEqual(json_data["error"], False)
        self.assertEqual(json_data["string"], "Responce doesnt contain a palindrome")
        self.assertEqual(json_data["answer"], 0)

    
    def test_count_palindrome_v1_non_ascii_value(self):
        url = f"{test_url}/api/v1/count-palindrome/®"
        response = requests.get(url)

        self.assertEqual(response.status_code, 200)

        json_data = response.json()
        
        self.assertEqual(json_data["error"], True)
        self.assertEqual(json_data["string"], "Responce contains non-ascii text")
        self.assertEqual(json_data["answer"], 0)

    def test_count_palindrome_v1_no_value_in_paramater(self):
        url = f"{test_url}/api/v1/count-palindrome/"
        response = requests.get(url)

        self.assertEqual(response.status_code, 200)

        json_data = response.json()
        
        self.assertEqual(json_data["error"], True)
        self.assertEqual(json_data["string"], "Responce contains empty text")
        self.assertEqual(json_data["answer"], 0)

    def test_foward_slash_works(self):
        url = f"{test_url}/api"
        response = requests.get(url)

        self.assertEqual(response.status_code, 200)

    def test_api_works(self):
        url = f"{test_url}/api"
        response = requests.get(url)

        self.assertEqual(response.status_code, 200)

    def test_api_v1_works(self):
        url = f"{test_url}/api/v1"
        response = requests.get(url)

        self.assertEqual(response.status_code, 200)

    def test_api_v1_works(self):
        url = f"{test_url}/api/service"
        response = requests.get(url)

        self.assertEqual(response.status_code, 200)


if __name__ == "__main__":
    unittest.main()
