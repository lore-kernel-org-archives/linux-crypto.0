Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=91.194.224.40
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797426917;
	b=HRovp4SqaNiQ2JUu1soq6MGDCpyMQgeYkjPu/7OuB66fDTva3nYZAYFb6bifuydNnIBZ
	 8UgYDqG96V/pM60K2XcN2MfgqFeC4FhwBBthz/G8KUAM+k6P0W8jt4UhIH/7gp3TSdkVJ
	 bADjkqhm5EpEjp9X4tLBRay4ScIp4YRbli2MaLFOOKOylIJP/JAPb2A8UPjd5adDm4B5c
	 2PGUauFXrH+dRX2CT8WYeiTvqYajzs3J53Q4mjJLtq0yBzyjcQa4tTVsdKGUWNUhra8Nh
	 b8zGpUGXj6e7bW+KU3JScbFgWkZSG8Tu61sRNHl1WNU4akk9hNaNNKEsd8dkdQcPJZw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797426917;
	h=DMARC-Filter:Received:DKIM-Signature:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:MIME-Version:Content-Transfer-Encoding;
	bh=f2TWV9PZ43nfz3SGEbKS+OfiYkBlgFHOQMrNrU+kuw8=;
	b=4IXYysCsaGiyPcvBpLqEdwCrzTFU92kBiT8e/ehicM8c2DluPX+CxgNfykXVVYWHPGll
	 GfJqRsVVV+cgzn26hSayiTNYVLwfgaEUAJR9uhBS/2mfo4KF/cjEPfnNvqCaDsScjcDWI
	 VPC/P/5xGHxfDl6jijkrJHmE3JubMn+lcWbMGn2kdBnEHuUlhRol7l9A1gk/Bb6Ii5ESO
	 6sJVSzjpLqIxPzhKmqm8I8vu0RyFMJSmvoSSAGF+3d96C6DvxVdwXLZa8cYUlKm5dul0x
	 MQEViELn6/uEpNHWZdy9E8w4564mF05GiD3qM19l7vaOIYtjFzEg2hL3EwceKad9Bdg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=osso.nl;
	spf=pass smtp.mailfrom=osso.nl;
	dkim=pass header.d=osso.nl header.i=@osso.nl header.a=rsa-sha256 header.s=mail2019 header.b="i6mx/NYc";
	arc=none smtp.remote-ip=91.194.224.40
Received: from mail.osso.nl (mail.osso.nl [91.194.224.40])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BF56E606A339
	for <linux-crypto@vger.kernel.org>; Wed, 16 Dec 2026 13:15:16 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org BF56E606A339
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=osso.nl
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=osso.nl
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=osso.nl header.i=@osso.nl header.a=rsa-sha256 header.s=mail2019 header.b=i6mx/NYc
Received: from mail.osso.nl (localhost [127.0.0.1])
	by relay.mail.osso.nl (Postfix) with ESMTP id 326121600CA;
	Wed, 16 Dec 2026 14:15:09 +0100 (CET)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple; d=osso.nl; s=mail2019;
	t=1797426907; bh=RHzD5jwv4I0uRIwE9hM+Uz0Py6XeOWTfwc/pf3ddE5I=;
	h=From:To:Cc:Subject:Date:From;
	b=i6mx/NYc78wl4CTco0KDRSPX9vNs0g+DY4WUTLPEILzyKvYz+ht0RZJkpx/0Xw8JH
	 TyEMjZNrTOmLj7SKSIJDR57ZZpQNuFyBb/wojPL4aEP0A7XxksQ80wBhy/KzLkXxZS
	 7lSFs3CAp1Z/tntAoA61yq5vMkIZ4ky5mVR0Y+u/ARpuEeyaP6G+g1aKPw/s77qaer
	 oxOMWIFSTtfhJw6W8tOZmTtKec28SbCuYML8MDG4C9vsOtzKKCbzONhOLzmliGkuOt
	 Utb3aD3nxi9Jg/+dmKsAbOuoihA9iZcZOxnqYlp7s+E7PBlyDVn5p47B1VDJFELJxE
	 xxvBTRLOq16ig==
Received: from walter-tux.osso.lan (vpn.mc.osso.nl [91.194.225.4])
	(Authenticated sender: wjdoekes@osso.nl)
	by mail.osso.nl (Postfix) with ESMTPSA id C55F5140650;
	Wed, 16 Dec 2026 14:15:07 +0100 (CET)
From: Walter Doekes <wjdoekes+linux@osso.nl>
To: herbert@gondor.apana.org.au,
	dhowells@redhat.com
Cc: linux-crypto@vger.kernel.org,
	Walter Doekes <wjdoekes+linux@osso.nl>
Subject: [PATCH] crypto: krb5 - Report the real error code on selftest failure
Date: Wed, 16 Dec 2026 14:14:30 +0100
Message-ID: <20261216131429.2124774-2-wjdoekes+linux@osso.nl>
X-Mailer: git-send-email 2.53.0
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

The CHECK() macro used by the selftests sets ret to -EBADMSG.  In the
paths that handle a failing crypto call, CHECK(1) is invoked before the
pr_warn() that prints ret, so the error returned by the call is lost
and -EBADMSG (-74) is always reported instead.  For example, when the
camellia cipher cannot be loaded and crypto_alloc_shash() for
"cmac(camellia)" fails, the log shows:

  krb5: Running camellia128-cts-cmac key
  krb5: !!! TESTFAIL crypto/krb5/selftest.c:193
  krb5: Key derivation failed -74
  krb5: Selftests failed

This makes it look as if the key derivation produced a bad result,
rather than the algorithm being unavailable (-ENOPKG).

The same happens for the PRF, encryption, decryption, get_mic and
verify_mic failures.  The "Encrypted message wrong size" message
prints a garbage length for the same reason.

Print the message before calling CHECK(1) so that the original value
of ret is reported.  The value returned by the selftest is unchanged.

Fixes: fc0cf10c04f4 ("crypto/krb5: Implement crypto self-testing")
Assisted-by: Claude:claude-opus-5-5
Signed-off-by: Walter Doekes <wjdoekes+linux@osso.nl>
---
Tested in QEMU (x86_64, krb5 and camellia_generic as modules) by
"modprobe krb5" with kernel.modprobe pointing at a helper that refuses
camellia.  Before: "Key derivation failed -74".  After: "Key derivation
failed -65".  With camellia autoload allowed, the selftests pass both
before and after.

 crypto/krb5/selftest.c | 14 +++++++-------
 1 file changed, 7 insertions(+), 7 deletions(-)

diff --git a/crypto/krb5/selftest.c b/crypto/krb5/selftest.c
index 67c4accd8cbd..dce344df0e71 100644
--- a/crypto/krb5/selftest.c
+++ b/crypto/krb5/selftest.c
@@ -138,8 +138,8 @@ static int krb5_test_one_prf(const struct krb5_prf_test *test)
 
 	ret = krb5->profile->calc_PRF(krb5, &key, &octet, &result, GFP_KERNEL);
 	if (ret < 0) {
-		CHECK(1);
 		pr_warn("PRF calculation failed %d\n", ret);
+		CHECK(1);
 		goto out;
 	}
 
@@ -190,8 +190,8 @@ static int krb5_test_key(const struct krb5_enctype *krb5,
 	}
 
 	if (ret < 0) {
-		CHECK(1);
 		pr_warn("Key derivation failed %d\n", ret);
+		CHECK(1);
 		goto out;
 	}
 
@@ -307,13 +307,13 @@ static int krb5_test_one_enc(const struct krb5_enc_test *test, void *buf)
 	ret = crypto_krb5_encrypt(krb5, ci, sg, 1, message_len,
 				  data_offset, data_len, true);
 	if (ret < 0) {
-		CHECK(1);
 		pr_warn("Encryption failed %d\n", ret);
+		CHECK(1);
 		goto out;
 	}
 	if (ret != message_len) {
-		CHECK(1);
 		pr_warn("Encrypted message wrong size %x != %zx\n", ret, message_len);
+		CHECK(1);
 		goto out;
 	}
 
@@ -332,8 +332,8 @@ static int krb5_test_one_enc(const struct krb5_enc_test *test, void *buf)
 	data_len = message_len;
 	ret = crypto_krb5_decrypt(krb5, ci, sg, 1, &data_offset, &data_len);
 	if (ret < 0) {
-		CHECK(1);
 		pr_warn("Decryption failed %d\n", ret);
+		CHECK(1);
 		goto out;
 	}
 
@@ -433,8 +433,8 @@ static int krb5_test_one_mic(const struct krb5_mic_test *test, void *buf)
 	ret = crypto_krb5_get_mic(krb5, ci, NULL, sg, 1, 1024,
 				  krb5->cksum_len, plain.len);
 	if (ret < 0) {
-		CHECK(1);
 		pr_warn("Get MIC failed %d\n", ret);
+		CHECK(1);
 		goto out;
 	}
 	len = ret;
@@ -457,8 +457,8 @@ static int krb5_test_one_mic(const struct krb5_mic_test *test, void *buf)
 	offset = 0;
 	ret = crypto_krb5_verify_mic(krb5, ci, NULL, sg, 1, &offset, &len);
 	if (ret < 0) {
-		CHECK(1);
 		pr_warn("Verify MIC failed %d\n", ret);
+		CHECK(1);
 		goto out;
 	}
 

base-commit: d74658b96e25068f71203c4be3d2c2c827f8b10c
-- 
2.43.0

