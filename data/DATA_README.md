# Local data setup

Download the files from the [official Kaggle competition data page](https://www.kaggle.com/competitions/ieee-fraud-detection/data) after signing in and accepting the competition rules.

Place these files in this folder:
- train_transaction.csv
- train_identity.csv
- test_transaction.csv
- test_identity.csv
- sample_submission.csv

Keep these files local. The competition rules restrict redistribution; do not commit raw data to GitHub.

The training transaction and identity tables join on `TransactionID`. Not every transaction has a matching identity record.
