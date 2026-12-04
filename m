Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=57.103.67.34
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796389904;
	b=iMrezIF9FKY0yiXbsY3AI3Yf0xBIDb9NRT0pJ82J28fGW1yEUKfoIQ6bTTvopeeA/Cpf
	 JAyu7QbgL/WqgHxv0yRNN5dEsCTp7wwG5mIZSJIhYljrpkDf3LWU4qNg7ZVYmQEztHkNx
	 Uo6dth9III+TzJhYIttqDFlYeimFGkT7ZkKWjwYKphgOmQKWUjhvSdW8V3NCBDP8jePOI
	 6/3nrn2KBlPS5QX/PdNtGREM+tNMVqbis7lXbHrFXl85uZJPJYxP9T+lW/0JUpjQ7kOEZ
	 8o8eo+RnPZi8fBAy6VCOddMED3m8OKC+bstdSbgOjI8wlqWgt6jpSfHzep+eR9tYSZQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796389904;
	h=DMARC-Filter:Received:X-ICL-RepId:Dkim-Signature:
	 mail-alias-created-date:Received:From:To:Cc:Subject:Date:Message-ID:
	 X-Mailer:MIME-Version:Content-Transfer-Encoding:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-Spam-Info:
	 X-Proofpoint-GUID:X-Authority-Info-Out:X-Proofpoint-ORIG-GUID:X-JNJ;
	bh=7gHPu5vo2CEODchdOwGw6Ou2hx36YsV5pQApuJ1QikE=;
	b=Wk0jGBPqv7OxRoPNoHKX4g9CF0WOpFwrp0CrJVTynRBxQg98/NxrnBiZQcAt/0LBBg6R
	 +qFB5FDpr8EMqTD179+eL2Irh3YGwLpYc1xNGOFfs9QrWKdK3o9CBzxkk492NiLSYCL5X
	 CvGvkHZZlo/4bBXB+T6FBZktw3c7+B4M4aCBY8uqBV9ion7ucFIv0ZPBYjdhEAEVSXDQ2
	 xRtfrZNr85ek93ubvcWDdGSXls2xX3B7MDfCu88FYPPiJbrAJMGeDLSQiy+lnd9oaKt4A
	 WHpn1Yt5/76JNVBnZAZZMON8H4vLR2G/KvQIzVcE3Q/pZuv6HrQws+UTsfoPV6Y0/+A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=hexcode.au;
	spf=pass smtp.mailfrom=hexcode.au;
	dkim=pass header.d=hexcode.au header.i=@hexcode.au header.a=rsa-sha256 header.s=sig1 header.b=0oZgjH6x;
	arc=none smtp.remote-ip=57.103.67.34
Received: from outbound.pv.icloud.com (pv-2006b-snip4-1.eps.apple.com [57.103.67.34])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2E425606A32D
	for <linux-crypto@vger.kernel.org>; Fri,  4 Dec 2026 13:11:42 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 2E425606A32D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=hexcode.au
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=hexcode.au
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=hexcode.au header.i=@hexcode.au header.a=rsa-sha256 header.s=sig1 header.b=0oZgjH6x
Received: from outbound.pv.icloud.com (unknown [127.0.0.2])
	by p00-icloudmta-asmtp-us-west-1a-10-percent-1 (Postfix) with ESMTPS id CC7A81800398;
	Fri, 04 Dec 2026 13:11:39 +0000 (UTC)
X-ICL-RepId: 01a2412e-8d90-7d0d-9035-cf1cc99e832c
Dkim-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=hexcode.au; s=sig1; t=1796389902; x=1827925902; bh=7gHPu5vo2CEODchdOwGw6Ou2hx36YsV5pQApuJ1QikE=; h=From:To:Subject:Date:Message-ID:MIME-Version:x-icloud-hme; b=0oZgjH6xj8fpdb4tSqnMpzHLn1AYYKfrCTme6/VHmscIu89rdChsgq+sXa5CtcSObC3i23Re9A3kuMwCf0FiqI7LWqjrplTlsdHHGWBcCek7SQyvi6pUb6nFVqvVW6gZ8N9dYt9OnDD48DfbsSbTKAsqkG/j0FX1SFmea24mWThlhc9J8oGnVxwc1ZTg35ajJmKx3QAiY5ZMno0BkUPAzvYgkJUF8uTZYBasRw9pcnBbK89u07RgICGH1htNdyX++ZStmFKyYiSebut+6Ug+LqgP24j4E6cLjQc5px07NVEmfvpdaBVr3cyrtYHNFIlVz1S4pmNgr6tAypWDxaAdyg==
mail-alias-created-date: 1784783801439
Received: from Fedora.mymodem (unknown [17.156.192.29])
	by p00-icloudmta-asmtp-us-west-1a-10-percent-1 (Postfix) with ESMTPSA id EFE0C1802337;
	Fri, 04 Dec 2026 13:11:36 +0000 (UTC)
From: HexCodeYT <pawan@hexcode.au>
To: ebiggers@kernel.org,
	Jason@zx2c4.com,
	ardb@kernel.org
Cc: linux-crypto@vger.kernel.org
Subject: [PATCH] lib/crypto: tests: Annotate POLYVAL test vectors with __nonstring
Date: Sat,  5 Dec 2026 00:11:28 +1100
Message-ID: <20261204131128.74519-1-pawan@hexcode.au>
X-Mailer: git-send-email 2.56.1
X-Mailing-List: linux-crypto@vger.kernel.org
List-Id: <linux-crypto.vger.kernel.org>
List-Post: <mailto:linux-crypto@vger.kernel.org>
List-Help: <mailto:linux-crypto+help@vger.kernel.org>
List-Subscribe: <mailto:linux-crypto+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-crypto+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-crypto+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjA0MDA1MiBTYWx0ZWRfX7q3Nj+gezKPG
 DK7BimkYV6m9bkUkMsqasHS4W2vuDslD5wUjyXcud6GqwyBNnuI7QCYtfd6NNRfV7UPKSLu9hy8
 B7aJ2CqqKq73gmfzs4c8lyk+Gu0kAVCFgwpwMCvlhXvLui3/iy+fnikFh4rQpyQHeEzGvlpP9Ck
 QoPMSou5CWe7D0uf+dktmrwhXYqFqIhKs/ihZgMSyzAMa/dfOantmwhxU+Y8M2AeW+dsZ6zoitA
 LOpA4WSVMVhEf35aKu9enezFa1TDWeCfsg2aWiJSMYgemGKVWhm4r98UsIkSLuxFLOwlkPQSAvC
 CdySj8vcv/7v68AealrDofezMV81lqOWaREXNmQiS1elZn4bWNizvMvOxNa+s4=
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjA0MDA1MiBTYWx0ZWRfX5g5Odz65wpOY
 CvE1VZo/lVd4edD5SyEzmzkqJEn57PjK4HYIxjZKbQjXowe0oqKo6H9kZFHrJtWgbBNoFrdUYr6
 IoBifQFXOe7Uqy9neUFCfVTjp3P88iM=
X-Proofpoint-GUID: 1MFy7MVhT3rAmSSR7zqpxljUUnFQAu5p
X-Authority-Info-Out: v=2.4 cv=LKzz05W9 c=1 sm=1 tr=0 ts=6b12bc0c
 cx=c_apl:c_pps:t_out a=aW9mcIavGNWWFvFFKOxBSA==:117
 a=aW9mcIavGNWWFvFFKOxBSA==:17 a=pUM-KoujPXoA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=51JdnUhQRHFq8RItG6ly:22 a=WPebEea6oYzwWx9jdHmQ:22 a=NEAV23lmAAAA:8
 a=-mkfWPZdWKhiYyMOF4sA:9
X-Proofpoint-ORIG-GUID: 1MFy7MVhT3rAmSSR7zqpxljUUnFQAu5p
X-JNJ: AAAAAAABCbCZunEdHX1X/iffEw6J8NqPOPVlm+Aeddasc3vGjuyC4JH8hbQB1uSrLVPaTL
 5rjrAA77oHFv0HuXw5NsqKfI2O9kAL2UX4ggzSDS8qGDv9eeeQGNCa95p5oAM4FhUZkPTO
 ucZ2xJUlsyuYF4lZs3aXtlrbV2oLx/ZFFg2Yl0PqB6sYy4Pw5/gC1w5c6KFIkuZboYj7aD
 F2gVnGfT8uwy+qjvRdecslMJXDb27Z8nCBQhcfTTZmsxOfxucLQuSh4G4JNPCYmGrsmHbr
 hW8vFY3FDmz2JcPCqqO1IbEU3ruC1CWTqr/s9NqZRUAQ/Z9KveeB8uA3J5g7mweho3AIaA
 06o7dnpV7iObUaWz9op59az8VbAIi4V8mTeUZ49nzzNSZmqea+QjtebhPKs/u2gUK/QQsf
 TVbGu0XM6nO6uxCMVlKRnz3M4s+l5WZeQq2ew0lsKSXijbGMgmVxlomgfq+YQ6dcjAql0b
 QwIDvbGuLznu13q09dttQbEhtkV7wqtZs5z+rMc3s242xHpwaHnLATxAaU2ARWhRfSnQ94
 XXVswkmfYv5hD/nj64E2+/PIpjNrDq8UmHcpx3QO+r8RiKn+xpVIHx55OMv9BVsKzbXDOH
 ZCPYdvbQVPUGgfhKhlXWfOv1Uw68V61sbN4VpwEfsKciB5yakMuCuXQ20YP8pnpM8YeYIS
 zHHMP9fJEpba0zuXQQATNNfJcshV1KVljVazTuGwsZHQAzA+mXCebuzOXunbkP2ckTS+In
 Xq86B9kaK+N+m8fKXnyVsyxqxkofl6coHv/+HYq28sqcuWvbOobPt8IhLQGXqLiYGwgQjG
 DMiXO55p+dBArSdh/X1CODvIIvyZREcYlHUiprmcpB6zSjJDauLY4HyG6Hcpoo8ffpS30M
 soTb9/kWpbF47QRYzwfdkgxLVGRdgiGN6kHWHM+OwK0Lj8MhM9j04y8VmU4vvLLixh4Njc
 b5JAGbmRhusdKBEwcLlj3bRQHpXZtrHX2/GPRfeC2lFidhsH4/3pn9XvyFUmtwbhooCjJ0
 KCPy/8ViruTZhrG2Dqk2+5ycv3MXOkaWC7EMjgtDFxgX5KMPBsLjqrAYQbziTxggSb+Xdv
 TgoZVFA4q9qU4UJI1zBa/+XRKQ7fJ636o4D1kkgWhJL7Cbxf1U1Abjqsghg5ZHTcgIhOh1
 E9vGbwmwyTJyWcvR/yoaAUUiJcnOMkCeUPmYUrB2tGTZtyMUX93hnf7rygMxZaXbP4zNZB
 fop1BevbCS3VuOA3obd7M1BN3sj35Up9gkVaJoKgRKOu7Fy+9RvM+cQ7d5Enooi1/MG65M
 Y=

The RFC8452 POLYVAL test vectors use fixed-size binary arrays that
intentionally omit the terminating NUL byte.

GCC emits three diagnostics when
-Wunterminated-string-initialization is enabled because these
arrays lack the nonstring attribute.

Annotate raw_key, data and expected_hash with __nonstring to
eliminate these diagnostics without changing the array sizes or
test vector contents.

Verified by compiling polyval_kunit.o on arm64 with GCC 16.2.1
using -Werror=unterminated-string-initialization and with Clang
22.1.8. KUnit runtime tests were not run.

ChatGPT (GPT-6.2) assisted with the proposed annotations, test
procedure and commit message. The contributor independently
reviewed the changes and verified the compilation results.

Closes: https://github.com/KSPP/linux/issues/381
Signed-off-by: HexCodeYT <pawan@hexcode.au>
---
 lib/crypto/tests/polyval_kunit.c | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/lib/crypto/tests/polyval_kunit.c b/lib/crypto/tests/polyval_kunit.c
index 2835929e8..54fbde732 100644
--- a/lib/crypto/tests/polyval_kunit.c
+++ b/lib/crypto/tests/polyval_kunit.c
@@ -38,17 +38,17 @@ static void polyval_withtestkey(const u8 *data, size_t len,
  */
 static void test_polyval_rfc8452_testvec(struct kunit *test)
 {
-	static const u8 raw_key[POLYVAL_BLOCK_SIZE] =
+	static const u8 raw_key[POLYVAL_BLOCK_SIZE] __nonstring =
 		"\x31\x07\x28\xd9\x91\x1f\x1f\x38"
 		"\x37\xb2\x43\x16\xc3\xfa\xb9\xa0";
-	static const u8 data[48] =
+	static const u8 data[48] __nonstring =
 		"\x65\x78\x61\x6d\x70\x6c\x65\x00"
 		"\x00\x00\x00\x00\x00\x00\x00\x00"
 		"\x48\x65\x6c\x6c\x6f\x20\x77\x6f"
 		"\x72\x6c\x64\x00\x00\x00\x00\x00"
 		"\x38\x00\x00\x00\x00\x00\x00\x00"
 		"\x58\x00\x00\x00\x00\x00\x00\x00";
-	static const u8 expected_hash[POLYVAL_BLOCK_SIZE] =
+	static const u8 expected_hash[POLYVAL_BLOCK_SIZE] __nonstring =
 		"\xad\x7f\xcf\x0b\x51\x69\x85\x16"
 		"\x62\x67\x2f\x3c\x5f\x95\x13\x8f";
 	u8 hash[POLYVAL_BLOCK_SIZE];
-- 
2.56.1

