Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=220.197.31.4
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797151714;
	b=wJoDqK1m2yEaz+/MweuxyK5N2IFa9mH+Go+gZ1VJSguipjg0Y384/vEGeuJ9chfGgIHl
	 Dc5B80deH83xm2ecn1r+gbeRQ4nQjQR5HIdSSXWfRDkuyc0GQg55qpNaT+95PYwRts8U6
	 aN8XMPMOZtR4H48Rf3n04Rrd/ka5HOd3bbu4ChaOxGVR4EO6VKBgupGKef1s6JLjs8cHk
	 l50LE9Q0Z5DdMWcYSUQejR6SNBG9Xgp9SNFfzx0aaBFSFONDyS9Cx17la6L+wykkziD5d
	 O48eSHQikj9ev8MD8qNwLvRsmQoXm0guxTBl9w+ygp93vHBJJWCZOeXpZ1Elm17/Ruw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797151714;
	h=DMARC-Filter:DKIM-Signature:Received:From:To:Cc:Subject:Date:
	 Message-Id:X-Mailer:MIME-Version:Content-Transfer-Encoding:
	 X-CM-TRANSID:X-Coremail-Antispam:X-Originating-IP:X-CM-SenderInfo;
	bh=lHsaT14ea9KgJbbyi4mxbx1REyVGO2SR/MoDYyQZdKM=;
	b=k+pLc4Pz4wNxQK7yFpoKetEVlYgc10KZCTiIZUNiApq+o8NU4LdbquwGD0Kf5DBAXC/K
	 va+HTCYjm0yR9wcD5NApuZXpo12+G99EAJOzn9jZ7vtFqgODlcG3ClAcNg6pfIPYjrd19
	 PasrQegtIWZtYLmSg9ug13PL4knNMOEoqsfQ490lfOm9dqjPNmEtJj8ZtNb3LbJhqASOb
	 YPlZlhUR4OXQibYxuyR2JkjcPT8QuLbcbIBfc/kWWktZuD5EhAMIYuz6tR+RbkSk/s4DQ
	 5yn6mOkkaLZKnvuJmLx58LQ8xlq51PrQkz8mO/yciJB0wKTxpbfcg6QtMXg5eaxksTA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=163.com;
	spf=pass smtp.mailfrom=163.com;
	dkim=pass header.d=163.com header.i=@163.com header.a=rsa-sha256 header.s=s110527 header.b=kORBzX90;
	arc=none smtp.remote-ip=220.197.31.4
Received: from m16.mail.163.com (m16.mail.163.com [220.197.31.4])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 34C3D606A339
	for <linux-crypto@vger.kernel.org>; Sun, 13 Dec 2026 08:48:30 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 34C3D606A339
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=163.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=163.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=163.com header.i=@163.com header.a=rsa-sha256 header.s=s110527 header.b=kORBzX90
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=163.com;
	s=s110527; h=From:To:Subject:Date:Message-Id:MIME-Version; bh=lH
	saT14ea9KgJbbyi4mxbx1REyVGO2SR/MoDYyQZdKM=; b=kORBzX906jZEaib2Ni
	kk3UFqp8kjvrlJAOQhdhsJ5p0b/mxb/feH2fUGxaTk/PYcR/t39Qk6LyTGsGL02o
	T7qT/nBiLSqGBgJvta5x3kOG7dMKofkdIiWsvHBpccIZu8H1kbD/RG4GZiBhNaD8
	JAUGUKskDxhlT3X8OkjX74k+g=
Received: from asif-Lenovo-Legion-Y7000-1060.taile08325.ts.net (unknown [])
	by gzsmtp2 (Coremail) with SMTP id PSgvCgBHghnHWx5rnymDKw--.6151S2;
	Sun, 13 Dec 2026 16:48:09 +0800 (CST)
From: Wanhui Fu <fuwh1120@163.com>
To: herbert@gondor.apana.org.au,
	davem@davemloft.net,
	blum@kernel.org,
	kees+treewide@kernel.org
Cc: linux-crypto@vger.kernel.org,
	Wanhui Fu <fuwh1120@163.com>
Subject: [PATCH] crypto: bcm - Drop the session count on AEAD init failure
Date: Sun, 13 Dec 2026 16:48:07 +0800
Message-Id: <20261213084807.1056927-1-fuwh1120@163.com>
X-Mailer: git-send-email 2.25.1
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
X-CM-TRANSID:PSgvCgBHghnHWx5rnymDKw--.6151S2
X-Coremail-Antispam: 1Uf129KBjvJXoW7uF15uFy7Wry3Aw1kZr4fKrg_yoW8Wr1xpF
	40k3ykKr4rJFnrG393Jr95Cry5AFZakay3Kw4rC34Sy3sxZrWFgFZ7Zw1jyF1DKFW8WayY
	9r4v934UWr1UtaDanT9S1TB71UUUUU7qnTZGkaVYY2UrUUUUjbIjqfuFe4nvWSU5nxnvy2
	9KBjDUYxBIdaVFxhVjvjDU0xZFpf9x07UrxhLUUUUU=
X-CM-SenderInfo: xixzxiqrsqqiywtou0bp/xtbC7glrC2seW8ko5QAA3t

In aead_cra_init(), generic_cra_init() increments the active
session count. If crypto_alloc_aead() fails, the session count
should be decremented.

Move generic_cra_exit() next to generic_cra_init() and call it on
the allocation error path to balance the count.

Signed-off-by: Wanhui Fu <fuwh1120@163.com>
---
 drivers/crypto/bcm/cipher.c | 11 ++++++-----
 1 file changed, 6 insertions(+), 5 deletions(-)

diff --git a/drivers/crypto/bcm/cipher.c b/drivers/crypto/bcm/cipher.c
index 8c3e9525c134..057d0ccd9def 100644
--- a/drivers/crypto/bcm/cipher.c
+++ b/drivers/crypto/bcm/cipher.c
@@ -4107,6 +4107,11 @@ static int generic_cra_init(struct crypto_tfm *tfm,
 	return 0;
 }
 
+static void generic_cra_exit(struct crypto_tfm *tfm)
+{
+	atomic_dec(&iproc_priv.session_count);
+}
+
 static int skcipher_init_tfm(struct crypto_skcipher *skcipher)
 {
 	struct crypto_tfm *tfm = crypto_skcipher_tfm(skcipher);
@@ -4179,6 +4184,7 @@ static int aead_cra_init(struct crypto_aead *aead)
 	if (IS_ERR(ctx->fallback_cipher)) {
 		pr_err("%s() Error: failed to allocate fallback for %s\n",
 		       __func__, alg->cra_name);
+		generic_cra_exit(tfm);
 		return PTR_ERR(ctx->fallback_cipher);
 	}
 
@@ -4191,11 +4197,6 @@ static int aead_cra_init(struct crypto_aead *aead)
 	return err;
 }
 
-static void generic_cra_exit(struct crypto_tfm *tfm)
-{
-	atomic_dec(&iproc_priv.session_count);
-}
-
 static void skcipher_exit_tfm(struct crypto_skcipher *tfm)
 {
 	generic_cra_exit(crypto_skcipher_tfm(tfm));
-- 
2.25.1

