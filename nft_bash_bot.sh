#!/bin/bash

echo "============================================"
echo "NFT Bash Bot - Task 7"
echo "============================================"
echo

echo "[1] Date from timeanddate.com"
curl -L -s https://www.timeanddate.com > timeanddate.html
DATE=$(grep -oP '[A-Z][a-z]{2} [0-9]{1,2}, [0-9]{4}' timeanddate.html | head -1)
echo "Date: $DATE"
echo

echo "[2] IP address from whatismyip.com"
curl -L -s https://www.whatismyip.com > whatismyip.html
IP=$(grep -oP '([0-9]{1,3}\.){3}[0-9]{1,3}' whatismyip.html | head -1)
echo "IP: $IP"
echo

echo "[3] Main headline from ynet.co.il"
curl -L -s https://www.ynet.co.il > ynet.html
HEADLINE=$(grep -oP '<title>\K.*(?=</title>)' ynet.html | head -1)
echo "Headline: $HEADLINE"
echo

echo "[4] Download link from bugzilla.org"
curl -L -s https://www.bugzilla.org > bugzilla.html
if grep -q "https://www.bugzilla.org/download/" bugzilla.html; then
    echo "Download Link: https://www.bugzilla.org/download/"
else
    echo "Download Link not found"
fi
echo

echo "[5] First tutorial from jmeter.apache.org"
curl -L -s https://jmeter.apache.org > jmeter.html
TUTORIAL=$(grep -oP 'jmeter_distributed_testing_step_by_step\.html[^>]*>\K[^<]+' jmeter.html | head -1)
echo "First Tutorial: $TUTORIAL"
echo "Tutorial Link: https://jmeter.apache.org/usermanual/jmeter_distributed_testing_step_by_step.html"
echo

echo "[6] NFT course students from moodle.sce.ac.il"
if [ -f "moodle_participants.html" ] && [ -f "moodle_participants_page2.html" ]; then
    cat moodle_participants.html moodle_participants_page2.html > moodle_all.html
    grep -oP "בחירת '\K[^']+" moodle_all.html | grep -v "שי גינזבורג" | sort -u > moodle_students.txt
    echo "Students Found: $(wc -l < moodle_students.txt)"
    cat moodle_students.txt
else
    echo "Moodle files not found. Please copy moodle_participants.html and moodle_participants_page2.html here."
fi
echo

echo "[7] NFT jobs from linkedin.com"
curl -L -s "https://www.linkedin.com/jobs/search/?keywords=NFT" > linkedin.html

grep -A5 'base-search-card__title' linkedin.html \
| sed 's/<[^>]*>//g' \
| sed 's/^[ \t]*//;s/[ \t]*$//' \
| sed 's/&amp;/\&/g' \
| grep -v '^$' \
| grep -v -- '--' \
| head -10 > linkedin_jobs.txt

echo "Jobs Found: $(wc -l < linkedin_jobs.txt)"
cat linkedin_jobs.txt
echo
echo "[8] Software non functional testing books from Amazon"
if [ -f "amazon_books.html" ]; then
    grep -oP '<h2[^>]*>\K.*?(?=</h2>)' amazon_books.html \
    | sed 's/<[^>]*>//g' \
    | sed 's/^[ \t]*//;s/[ \t]*$//' \
    | grep -v '^$' \
    | grep -v 'תוצאות' \
    | grep -v 'לדלג' \
    | grep -v 'software non functional testing' \
    | head -10 > amazon_books.txt

    echo "Books Found: $(wc -l < amazon_books.txt)"
    cat amazon_books.txt
else
    echo "amazon_books.html not found. Please copy saved Amazon results page here."
fi

echo
echo "Done."