import unittest
from simulation import chroma_service as rag

class RetrievalTests(unittest.TestCase):
    def setUp(self):
        rag.reset_db()
        rag.upload_document("apple banana apple")
        rag.upload_document("orange pear")
    def tearDown(self):
        rag.reset_db()
    def test_exact_match(self):
        out = rag.query_rag("apple banana apple")["retrieved_chunks"]
        self.assertEqual(out[0]["similarity_score"], 1.0)
        self.assertEqual(len(out), 1)
    def test_no_match(self):
        self.assertEqual(rag.query_rag("watermelon")["retrieved_chunks"], [])
    def test_partial_similarity(self):
        score = rag.query_rag("banana")["retrieved_chunks"][0]["similarity_score"]
        self.assertAlmostEqual(score, .447, places=3)
    def test_empty_query(self):
        self.assertEqual(rag.query_rag(" ")["retrieved_chunks"], [])

if __name__ == "__main__":
    unittest.main()
