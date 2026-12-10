Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.216.49
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796872278;
	b=tk+L0FEVkRAnlcTarKSD/nkVBNbMXucQfdD0k/witfwV7QyYtBTBKs0rCYyeDWIhpQOR
	 J52bA02sbe6GbFbILw5cW438SBvdSPqMWZbWLcK3cl0yR5syXF4CKhxihhbIJ6kq5E6R9
	 QP3KVT8ZdCJaTYXBBRJeMX6lMcHWegFVsd7U0BaVbVXiKZt1ijaRY2tqcbIoqVbPBpXB4
	 1nPH7iCghLvIa8UyXCshovaYTGNYhmCZ5l7xnadbw3kedx0MKZz45p5Axp2mnkeU7HJg5
	 CwMdO2YertBO7A/JqyAtXWhh9/0YKvNA/kKlZ+xsfEftbzooh2g3zPudbY3DNyNH+rA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796872278;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=lEz5eR2e4Sl1FLvvl8e/MeXiyWCWlbRZVkPMB6WZs/U=;
	b=4eZmZVEZprNFKcNkPbeYA111faBtNxmqTQV2yiitQ3zR8491ISzSjpFrIKrr3kmhw3Ic
	 g2cy4XUcx1LyklFvWP8Zw8e4UbMBJgc4BhYxsJNkQEOaD2/1tA2yFWX8rjhYr4VxWAgDX
	 c8lfQRBIwa7xlekb/84tRon73jqnqphPV7ekomQ5RZ/w22Wrqz6NbzmdlZDdPjXpkSwaq
	 OVfu3pPBj2VI65zifbJZ+IKXhikxgQRarbUAjkcpyuVyQVDg1/ikiMjt3urgbJljjqhYL
	 iqqu2nHtxbkQ6zWy+K4p1ADdW1BpKVf4AV1KcTnJaLNEsFyluLQsLifhX9Lyv4V0ILQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=mMQO3BhS;
	arc=none smtp.remote-ip=209.85.216.49
Received: from mail-pj1-f49.google.com (mail-pj1-f49.google.com [209.85.216.49])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 18C02606A338
	for <linux-crypto@vger.kernel.org>; Thu, 10 Dec 2026 03:11:17 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 18C02606A338
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=mMQO3BhS
Received: by mail-pj1-f49.google.com with SMTP id 98e67ed59e1d1-3b403511a3eso165739a91.1
        for <linux-crypto@vger.kernel.org>; Wed, 09 Dec 2026 19:11:17 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796872277; x=1797477077; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=lEz5eR2e4Sl1FLvvl8e/MeXiyWCWlbRZVkPMB6WZs/U=;
        b=mMQO3BhSXCDUDXP8X25hqSBjYJGqACxkFohA/ZTsmnwt6MPBVTWPcALXN/0yrq++g2
         UeDcgbP3nYEmfx5XE8ttiMx2f1HKsms8cDi9PM4vhSHcpro3kMgszZqJY0NFv4i2BnOU
         tmQwoG4pJQ5Ynnpl7IaKd3omtwfAGIl7Kr0I2tPh+v0geVgSiMCMhYEL+BSUlE2wRIq8
         cDgJzo9zKi/YFEMVBDzmE7pJ/itC5TrcuDMkoSoyWe+Bz182p0t/w2rFzm2M2EwQTcUQ
         C1o+Yqgpt9MkmIoSzeKnnEjxiS4J2nTHOhyaTwzz6dIUAbbEuCnAxwMmCV6ZiqM9cCDH
         lRKA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796872277; x=1797477077;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=lEz5eR2e4Sl1FLvvl8e/MeXiyWCWlbRZVkPMB6WZs/U=;
        b=d+TCYoy55jFTBcOLhOUnUcvEViX2lIwd97l+he5Y5PRMRLdxN3GNcGezNcpzMmLoYc
         cxcG4R7aiVQ0sQhcI5gMEJnIlcdAol0mtqYjUbNtnJ1u848mebcu0l5ib/ho2iSvCWtG
         834x3xFRc6geOwUhyukwiignhuMPiBQ87S7uT+nG46R0fk5NpBiIVr7uRkAOJK0ljUlT
         GJ5yMD8vKgCoT2Db9tfLuXcngNQK7YM02SLiLzlBIbgtEt06+PsNdonY6JjYsQ+YjANp
         hG+7nG2re4tbv3/TpgRb0hQ5in9WARVntTX/kD+fEcNCQLAlv1Xnp7RMO2SeK7QFgXQU
         0VGQ==
X-Gm-Message-State: AB4q+uF+0HDgVqm15/dm4xWQLqLBMUCzsD1Hc16X/R7Vbm7ZnsC0c9Ay
	ITvrE4lHDG6gG3mIDPAxxuEKmPQmCucdWAhBY48OfCSWP0JbGhCyl9dArWb9cb0Efs8=
X-Gm-Gg: AZFdTZdP5elm/6YnneC6keN0rCxMNFud+FNnBdXlWfqwk0l869xSNrk4cMI4le4L/Ji
	TskRqvJdO50Mboak0npVPAaEszdSSaox2q/Oui1fObzsEzYJ6xf+jFt75x6/oCgj2F05M6XU4l2
	AFstWfcw8cgpe0AQCYx2aDFY93XbhUvOCzbneuBXy8BzPzaF4uhC6bSnP99DGL3CVkuG1aegpqP
	WLXJvCtgAtuc5Q9d10XYrpr45SWOWPku/85FakMqMo+S5SVu6X6iThogmCzY4M6cNorjcjTslaG
	yksY/tZ4itIXQlHIO1X1mnpJXD2tb1ubIgNgTCeUozAeypesZJlm1YuvhqfDEIX6TFF6ZoBwvK/
	9JhLTgWDiz//1S0VSSM2xsdFAZZeFjbfrPcxhDYGVwdVUJSCOr0A6dMdkCNGbS8G2eGXDm66+po
	irKxZeQ9Law3019dyWE5Cec84xJ6qo4Hwz75GKxtphYrgtBT2KiwCnOI2kUMOAG+LlV8/BZJs1Q
	STo4+eXQqdW/nHSGOGdM2pdE/2syTUIV/g+PC6dCVO0ARYAsoSFl15Km5zqw0J/HqWvCtlix1HT
	zgQnZweh0w8o0fIMjTTJGxABASPO/MUURwUM1uOMz+Miqx9TVUc1zAf0Jhzg3PoUEwpRv6tYcnZ
	Q66zaeEvYbhDm3elJ9N7O+waXFIwTx7TerhcPms7wM+8pOqbCLB7s/OdZ
X-Received: by 2002:a17:90b:524f:b0:3b4:22d:e072 with SMTP id 98e67ed59e1d1-3b880c175d5mr5759425a91.5.1796872277391;
        Wed, 09 Dec 2026 19:11:17 -0800 (PST)
Received: from localhost.localdomain ([114.205.61.184])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b8a052873bsm1066734a91.5.2026.12.09.19.11.15
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 09 Dec 2026 19:11:16 -0800 (PST)
From: Sanghyun Park <z2ad0nam@gmail.com>
To: Herbert Xu <herbert@gondor.apana.org.au>,
	"David S. Miller" <davem@davemloft.net>
Cc: linux-crypto@vger.kernel.org
Subject: [PATCH v2] crypto: geniv - copy the IV to dst for out-of-place decryption
Date: Thu, 10 Dec 2026 12:11:03 +0900
Message-ID: <20261210031103.5032-1-z2ad0nam@gmail.com>
X-Mailer: git-send-email 2.52.0.windows.1
In-Reply-To: <20261210011930.3397-1-z2ad0nam@gmail.com>
References: <20261210011930.3397-1-z2ad0nam@gmail.com>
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

seqiv_aead_decrypt() and echainiv_decrypt() pass the IV to the child
AEAD as part of the associated data, so the child never writes
dst[assoclen, assoclen + ivsize). For an out-of-place request nothing
else writes these bytes either, although they are part of the output.

Since commit a664bf3d603d ("crypto: algif_aead - Revert to operating
out-of-place") algif_aead decrypts out of place and copies only the
associated data to dst, and recvmsg() returns the unwritten IV slot to
user space. When the result is received with splice(), dst is a page
allocated by copy_splice_read() without __GFP_ZERO, so each request
returns ivsize bytes of the page's previous contents. With
init_on_alloc=1 these bytes are zero.

Copy the IV to dst for out-of-place requests. dst only has to hold
assoclen + cryptlen - authsize bytes, so make echainiv_decrypt() reject
requests shorter than the IV plus the tag before the copy, as
seqiv_aead_decrypt() already does. The child failed such requests with
-EINVAL before.

Before v7.3 any user can bind these templates through AF_ALG. Since
then they can only be bound with crypto.af_alg_restrict=0.

The problem was found, and this change and its tests were prepared,
with the help of an AI coding assistant (Claude).

Fixes: a664bf3d603d ("crypto: algif_aead - Revert to operating out-of-place")
Cc: stable@vger.kernel.org
Signed-off-by: Sanghyun Park <z2ad0nam@gmail.com>
---
Changes in v2:
- echainiv_decrypt(): reject requests shorter than the IV plus the tag
  before copying the IV to dst, as seqiv_aead_decrypt() does. v1 wrote
  past the end of dst for such requests.
- Kept the Fixes tag: the IV slot is returned to callers only since
  a664bf3d603d.
- v1: https://lore.kernel.org/linux-crypto/20261210011930.3397-1-z2ad0nam@gmail.com/

Tested in QEMU on x86_64 with KASAN, on v6.18.67 as an unprivileged
user and on mainline b83b037f934e as root with
crypto.af_alg_restrict=0. With this patch the IV slot held the IV in
every round when the result was received with splice(), and echainiv
and seqiv requests with cryptlen below ivsize + authsize failed with
-EINVAL as they do without it, with no KASAN reports. Other stable
series were not tested.

 crypto/echainiv.c | 9 ++++++++-
 crypto/seqiv.c    | 7 +++++++
 2 files changed, 15 insertions(+), 1 deletion(-)

diff --git a/crypto/echainiv.c b/crypto/echainiv.c
index e0a2d3209938..ab66fd7bcc71 100644
--- a/crypto/echainiv.c
+++ b/crypto/echainiv.c
@@ -79,7 +79,7 @@ static int echainiv_decrypt(struct aead_request *req)
 	void *data;
 	unsigned int ivsize = crypto_aead_ivsize(geniv);
 
-	if (req->cryptlen < ivsize)
+	if (req->cryptlen < ivsize + crypto_aead_authsize(geniv))
 		return -EINVAL;
 
 	aead_request_set_tfm(subreq, ctx->child);
@@ -93,6 +93,13 @@ static int echainiv_decrypt(struct aead_request *req)
 	aead_request_set_ad(subreq, req->assoclen + ivsize);
 
 	scatterwalk_map_and_copy(req->iv, req->src, req->assoclen, ivsize, 0);
+	/*
+	 * The child treats the IV as associated data and does not write it
+	 * to dst, but it is part of our output.
+	 */
+	if (req->src != req->dst)
+		scatterwalk_map_and_copy(req->iv, req->dst, req->assoclen,
+					 ivsize, 1);
 
 	return crypto_aead_decrypt(subreq);
 }
diff --git a/crypto/seqiv.c b/crypto/seqiv.c
index 678bb4145d78..9ace1c0b1d93 100644
--- a/crypto/seqiv.c
+++ b/crypto/seqiv.c
@@ -119,6 +119,13 @@ static int seqiv_aead_decrypt(struct aead_request *req)
 	aead_request_set_ad(subreq, req->assoclen + ivsize);
 
 	scatterwalk_map_and_copy(req->iv, req->src, req->assoclen, ivsize, 0);
+	/*
+	 * The child treats the IV as associated data and does not write it
+	 * to dst, but it is part of our output.
+	 */
+	if (req->src != req->dst)
+		scatterwalk_map_and_copy(req->iv, req->dst, req->assoclen,
+					 ivsize, 1);
 
 	return crypto_aead_decrypt(subreq);
 }
-- 
2.47.3

