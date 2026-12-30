Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.193
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798662750;
	b=Y2ubkVHo0LoVFePP4o5Q7tZbOnav7ConvWKJU54/g4kJoa5GdRut+LqaoD4VP+GJfK8y
	 gB3NCYmVMnLb/KIA2xg70XMuOvMNLX/xKbjAMf0OCfEdEK/gZayFzzTHb4ulNHoIraG2j
	 BERBuLKjwUSHNZPYWTUnvRUDv3KaowbMVIXuODLJCXvQzmgFdNVxfrkjS/o+6KbtPAi8O
	 //KWjrSwlspC5nHaHo906FoXg47R9dyivXYabyyFeaRjFgIMJ8Z55S8RQ4nbhGWRck48c
	 Zi89XdPP4/PDmsziSby2gEVGv/XJ5XB/Bj12+yjBH0ux8RLIK1taFjYgSTHoAITQNyA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798662750;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=AUbW5UoaKtvVmgsfCHBN8QHrZvz7cyOZUqDun7e+z74=;
	b=O9wYDYUa8VlusszsqWR48v9s07ChltaQNHC0rcxu+TrjEKFB05cGzwhPfvGrIdcXChgG
	 CdEW53J1PumeGnAouTUQZAT4YEp7JtY6aqp/RQUJezS+qOzhMIROPqfP4BhVhOO1i/aJk
	 EtxlsnYbDVisw9bX/TSgm7kx5vnz8ZYM9G4w5XFdfi4V/skVKUtR6/cMfsaBpbuntLvum
	 mL30A+P49Sd6lHOWth+Ke9RZnmfrFHxICyo//r0+UgiJbDVsdmoC/LEg47Kyr5lsUNybl
	 sbDem4QoNldBbrBxVy0KTtqsXY1rFBH5ef6jhKXmHF66ycPPIgy1hJ9vnc36tY7jd8g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Sh+LEGbD;
	arc=none smtp.remote-ip=74.125.82.193
Received: from mail-dy1-f193.google.com (mail-dy1-f193.google.com [74.125.82.193])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id F0D98606A683
	for <linux-crypto@vger.kernel.org>; Wed, 30 Dec 2026 20:32:28 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org F0D98606A683
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Sh+LEGbD
Received: by mail-dy1-f193.google.com with SMTP id 5a478bee46e88-38d387cb0a3so3554383eec.1
        for <linux-crypto@vger.kernel.org>; Wed, 30 Dec 2026 12:32:28 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798662748; x=1799267548; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=AUbW5UoaKtvVmgsfCHBN8QHrZvz7cyOZUqDun7e+z74=;
        b=Sh+LEGbDE2XKyP94m5Elm7kpj1gTIAKuMe5OEoWG4CGuLTdjECzjH3z6XcWsCO/sO/
         7CxZ6sB74ZrjeYKsODfKt5GSx8iZgxF45100Cg5MAjmww3kBCGBo5Qfpi7/nHKFCIsRR
         oskfLwl2XJTL8qTj64ibfWX2i65mQCnBcOEUFigS8XLPpvabVonE0h4WWRAmRTsEiQ1R
         gO2vPICRLGwd/UI15E4IfJbRv5dp8CG1NKri+NlsemCnQmt5OPPCTqhHpvPy8FdfQ6+M
         VBnZS1riLfZpxPqRVfoXIZxVLeNRM0oKtyxJB6Vtjk95jg/KMDRt4gE3prb3jCZaSsTi
         Cz2Q==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798662748; x=1799267548;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=AUbW5UoaKtvVmgsfCHBN8QHrZvz7cyOZUqDun7e+z74=;
        b=oftaAe1mEDbuN2m2pf9HTKOSDIYC12T+OGPwIdON8cWxbzW23u0wLA2FipYU41FNJ+
         zO/P9EbCS59VpwtisQg8Pm4SpiFhO3F5ItBMkq8EfK8eHz+NT+1RxKkKU/eExAR9J0YV
         GhGxdTgRkqcDTx/pe5w8OTPytm1AYiCA2D8nN7X68zTz3ZcGoi7ERCA5PhopIsAhIHiK
         PePWFf/wz77G+rAI9ud7mvJ1btBdAmeGCv8wgnpCyWcqJfwxyXV+8aAtebkGW2q+SKCu
         SXaNs4fAiJajnxhIcVYIrrr7mqOczyDmvKs7YzCuyYB4exEw/ePOUs+a8BBjVytYH34V
         14xA==
X-Forwarded-Encrypted: i=1; AL+hErEgcpC+18T/C2QZc7gA+HIsbPauEcII1MQyQMxE45u8KxNdl7A9Oj5F7YmRfzOvAXVoxGl2f8ioC+OCrwQ=@vger.kernel.org
X-Gm-Message-State: AB4q+uHwvCL4BmiK7roYSZvR6qyTnu4ebg0WTEi6AI9Qiwh2HqlqXajf
	d5VwoNLDjJzE7w+Wp/8oAEwz0MJRXwZoc/IZIZTLFVbM8pfW28AIOnXp
X-Gm-Gg: AZFdTZeyqz/7xq7Zj4u6z9tBjQk2sUV0cSoXvHRlcylKVzoyckz2RX1YVh3ImAA2R78
	GCL06fOzzdtAcGc0t4bS/r2VMURFPMmbGn3j5aX3q8dWFHyQi5gYDzC0AHSCBR9jz08U8CV/tU4
	iexh8HqjOxdROO15bOr8p1AbzsvHGBr0yC3fJnA8GGYOIGzrbTERAyFq6LfEGrT3rGCyPHseQVl
	C+CN7tYtLpkwcKkRQCKCxbRPIrgAFSEq5k4uvSiVWI35yGN8bzLx964na800I/u0UiEygig37rm
	Xx1wh8KD+inCM3i8Tc27a9O706x/LcBmqqu7iUu8rhrO89lJAd/ZTASVq5yFVRyNDpfM44LGsh2
	zsJicvaLFj92xFpyplhErldbU/x+sG89PaRMq8IH65aoVB1DN/b5zf7AlaOxPrMkAJG/bQ1T9Iw
	tHtA9EodxvJLFtD+u8jLTAqyqQaH1OSjWOjqku+YRKUqoW7YJHtNHib/+OLAuW/uQCkfS7DgTC9
	BhqW1idYQSptA3UwcvKnv9qynpRRLMEzzhbWIDDA+Y6YxIFMNlOL2zTgY4D4aBtg+c4aTtYa9eI
	m8D4rwBXQwHgVbbhIRIw4+3Gd4xGoTQJcES2Fidcyy8/e2OCgKkCQDtsr7+VDX2e8gQdGogh/iJ
	YQS1l9FYkPgJscO5wjnIqDghJErT7ag==
X-Received: by 2002:a05:7300:a202:b0:38a:c2d4:6025 with SMTP id 5a478bee46e88-38ad4a71408mr29735809eec.7.1798662748003;
        Wed, 30 Dec 2026 12:32:28 -0800 (PST)
Received: from localhost.localdomain (c-24-5-74-208.hsd1.ca.comcast.net. [24.5.74.208])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-38d38c24cecsm46239847eec.10.2026.12.30.12.32.26
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 30 Dec 2026 12:32:27 -0800 (PST)
From: "R. A. Yin" <ryingp@gmail.com>
To: David Howells <dhowells@redhat.com>,
	Lukas Wunner <lukas@wunner.de>,
	Ignat Korchagin <ignat@linux.win>,
	Herbert Xu <herbert@gondor.apana.org.au>
Cc: "David S. Miller" <davem@davemloft.net>,
	keyrings@vger.kernel.org,
	linux-crypto@vger.kernel.org,
	"R. A. Yin" <ryingp@gmail.com>,
	stable@vger.kernel.org
Subject: [PATCH] pkcs7: Fix out-of-bounds read of indefinite length certificates
Date: Wed, 30 Dec 2026 12:29:21 -0800
Message-ID: <20261230202921.2932-1-ryingp@gmail.com>
X-Mailer: git-send-email 2.46.0.windows.1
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

pkcs7_extract_cert() adds two bytes to the length of a certificate that
uses the indefinite length form, to make room for the end-of-contents
octets.  But asn1_ber_decoder() has already counted them: the length it
passes to the action function comes from asn1_find_indefinite_length()
and runs up to and including the matching end-of-contents octets.

x509_cert_parse() is therefore told that the certificate is two bytes
longer than it is.  If a malformed certificate is the last thing in the
message, the X.509 parser can read past the end of the buffer:

  BUG: KASAN: slab-out-of-bounds in asn1_ber_decoder+0x1ac/0x8ed
  Read of size 1 at addr ff110000025793ae by task repro/32
  Call Trace:
   asn1_ber_decoder
   x509_cert_parse
   pkcs7_extract_cert
   asn1_ber_decoder
   pkcs7_parse_message
   verify_pkcs7_signature

The overread is at most two bytes and the message is then rejected with
-EBADMSG.

Drop the adjustment.  Well-formed indefinite length certificates are
still accepted, as the length already covers them.

The bug was found with the CBMC model checker, driven by an AI assistant
(Claude), which also wrote this patch and changelog.  Tested in QEMU with
KASAN on v7.4, with and without the current mainline pkcs7_parser.c: the
report goes away, and signed messages with definite and indefinite length
certificates still verify.

Fixes: 2e3fadbf730f ("PKCS#7: Implement a parser [RFC 2315]")
Cc: stable@vger.kernel.org
Signed-off-by: R. A. Yin <ryingp@gmail.com>
---
 crypto/asymmetric_keys/pkcs7_parser.c | 5 +----
 1 file changed, 1 insertion(+), 4 deletions(-)

diff --git a/crypto/asymmetric_keys/pkcs7_parser.c b/crypto/asymmetric_keys/pkcs7_parser.c
index d15c522d1e83..54983d83f3f3 100644
--- a/crypto/asymmetric_keys/pkcs7_parser.c
+++ b/crypto/asymmetric_keys/pkcs7_parser.c
@@ -459,14 +459,11 @@ int pkcs7_extract_cert(void *context, size_t hdrlen,
 	/* We have to correct for the header so that the X.509 parser can start
 	 * from the beginning.  Note that since X.509 stipulates DER, there
 	 * probably shouldn't be an EOC trailer - but it is in PKCS#7 (which
-	 * stipulates BER).
+	 * stipulates BER).  If there is one, vlen already includes it.
 	 */
 	value -= hdrlen;
 	vlen += hdrlen;
 
-	if (((u8*)value)[1] == 0x80)
-		vlen += 2; /* Indefinite length - there should be an EOC */
-
 	x509 = x509_cert_parse(value, vlen);
 	if (IS_ERR(x509))
 		return PTR_ERR(x509);
