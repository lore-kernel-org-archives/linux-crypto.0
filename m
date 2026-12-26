Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.170
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798244852;
	b=PFqQZr+NmFIPxu5oZmom8xdl9mCtAWURm5TlDh42mPadtImNtzqhfrJgbPnFx+BuN7GW
	 xJ/rvaMkB4/ARuITI6xMQoAgE3nZaJHKnQxoozDvro9okF/XRNg6Oa7JQd8GZvgu7pt+D
	 6IgZEW7a9itqxUjbrihodT0uG6YnBwF1RXVnrMoCdx96MewSLsv1+WV6n4Dm1pg8xQrUe
	 ytfwygfCOqGUrGqGJWpjDJ6UFpE0TR377FUqWKx+1MrxXr6h/+6tfqOoLR5T5z/yj8pOy
	 idi9cpTl7bB5ToW1/OgQJvgpI4j2ZcoQhlHdV/BS+QEh2ijA+Cq1z3O91T7Z1APNLCA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798244852;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=MDR4BS73Ywf4kfEzX5OtNP5oXk7D1PzZujJavTUfPwM=;
	b=r3iVAjgTABdPN+b0A//eCOCptXt9iP0P5NYp9TaTsA6AK9j65CYW3anxZ0j+p++vf2x0
	 J9qpFZbzlL4oLlgKW5OxS6aj9VnVHuxD9daPdto39OfmOIp5slj+RDGYpwgWWfxMOnjxF
	 Vt5WxyRSF9KXhJPwN2oDBGDLF4mLJZ/QFzla9Y8b64mwNCzLb2UT0/McZcT8EmXFgCcAf
	 049LPsmg9GiHYoNhc8oSGwLqxttdOH/wIB5L7rjBwCiPXmFrJgI+8aHuqkeQSrz+qTikX
	 P/JXPRjlHnwCbUcErnX8/aruaB7LzKV75UpCtsNtxkHRqSF7dDAl35vJQBy0J02wu2A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=kmfgVBkA;
	arc=none smtp.remote-ip=74.125.82.170
Received: from mail-dy1-f170.google.com (mail-dy1-f170.google.com [74.125.82.170])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1D85A606A323
	for <linux-crypto@vger.kernel.org>; Sat, 26 Dec 2026 00:27:32 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 1D85A606A323
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=kmfgVBkA
Received: by mail-dy1-f170.google.com with SMTP id 5a478bee46e88-38a3a7cb097so7312412eec.0
        for <linux-crypto@vger.kernel.org>; Fri, 25 Dec 2026 16:27:32 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798244851; x=1798849651; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=MDR4BS73Ywf4kfEzX5OtNP5oXk7D1PzZujJavTUfPwM=;
        b=kmfgVBkABYl1NQGJoLTBX6eZ9LY3J1CBRUnyVv0ujCaIOjyKlLx8O++6pnspovJjiZ
         dbsQLHuSE9stuffrqL9i2a3AtUaLqD/g7T9QH5ykg1LxwoocYMeBSxAzGsCFU1fu/N+q
         EY4L0WrIyHNWEQjJxn0VxlqVG0AOTndnr4WlyMFCsHsjYGnC16qoZdoEKgoD60Lw9uv5
         +LJ+vxmzeXglbwNlyLygR3lfbxszBW1PSz68t7QlFwFCGOLFT9Ew0Q/sYMzrSTtBSufM
         0LLSIVrvDwNKK5hhnLJ2iQa479itKT6Fet67Ch2HzT8Rstf16PBn1IzXH89vCJS6QNml
         jfIQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798244851; x=1798849651;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=MDR4BS73Ywf4kfEzX5OtNP5oXk7D1PzZujJavTUfPwM=;
        b=NunNj0YOJVmlf2/oxKOCG74lH8xjfvrNGqphppgjdV9MZiAR2sFke4IV9vRjFZ9VS3
         mAfe6h1rZ93vQ2iH/7vj03fukjB7aM+eP7OqG5aLnW+39rNEgOjFiHlN0mcp8pt591O/
         +1SqHtfsX6Z9dGHLOqYKgZ46Wz3vTQlj0R3a373djcNERnEb0OAZsw5bxlkwzuwRmhxz
         hYnfcQPyzReRFsTFbbJ73bMH3iuinxkROq2qcLGPzvCilaa/jKAyfM3vtXC0mnDCZP6X
         PXO2Bko9g1105F95zbpbWdrpGQHBlCYTm5jqCIgEkhBfd4nlTuX1lAqicNb0vclmzKyd
         wxcg==
X-Gm-Message-State: AB4q+uFurPiOheERwf9qoHSFC5B7wDpcdZZOJF9yqfEGS8UJ3M+LxFyR
	P8z43RrMBNzo4VnH8lR+HPnW5U8I9o8kQ+L0T8/R3bjrF+0xZhnViFtd
X-Gm-Gg: AZFdTZc65H0Mic+L98hxZeG2jr9UaTmsfLCXt9/97GsLHBMYMPi4Dt+ZjmC6BvDR1p7
	wgBcWG1AJI7KgDTOg8ZdteOa8+f7kj6mqm1ZaC4R2UI71nxKiNHV9TbqEhwSK83qPR242ubsJhM
	YpvVHo4gyjKd6Ve3YuLUc+A6rzw7C5aDNyAy+qAUnhD+DE8SrOQI9YHvXcN3JJu4fj8kX6FuNQ4
	UESMxoVuuA/w6DtimRltJRPyZUagdZ4MM8ftGII0azDVNNzgplnlvpXS3dqa/M7fbFLqirv7pnB
	j7Zqn/MjI+iEy194zw1P71LLHLSagXRYfrxrvjy3/qig2BGsRY1mkL85YWCYmZ9s+WibD1pedOx
	SIJp1oWfjGCDMOgu9Hr0ZyHnFcd2yTwnRH40S8Mff4rN250j15vVNZ3wKSCsexohNt2jXj2kJPQ
	3fJDmlJqjXuG7iD5p4JPksYs3ioXVrjui1mqYqYylxrW5Zql3OPWdAksSH2TSuYXFfzwYSTBWro
	3Fee9dpLKwqYS6qdRmwRC8ij2T3+1Yad2UK7/bB6B5SzEyVXW4zNHaH5xlha0F9MWs+jR5j+g3r
	ThNCV+3gCY9yKxIXS2EBx6k1a1/PjABflL2bnumIgxZEEND2KFlUHDLColNsreDkL+qmJWFe070
	M/VcLCY8gk6DBwkN2oY3DPLqpA9qH8ryTvkl2m4dA8Hbq+rESZHPTqoLwAG3wZaB/emFSplAdWn
	sixQ36wY4SYd+6tJJa4NmpWpnzV7vcZH0/fH4O+/Iqd/mCMzlM3KcBG1JaBacC
X-Received: by 2002:a05:7300:7312:b0:387:217d:98d with SMTP id 5a478bee46e88-38b2795968bmr17815313eec.32.1798244851122;
        Fri, 25 Dec 2026 16:27:31 -0800 (PST)
Received: from ryzen.lan ([2601:644:8000:37f::e34])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-38d3c078a3dsm2396755eec.26.2026.12.25.16.27.30
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 25 Dec 2026 16:27:30 -0800 (PST)
From: Rosen Penev <rosenp@gmail.com>
To: Herbert Xu <herbert@gondor.apana.org.au>,
	"David S. Miller" <davem@davemloft.net>,
	James Hsiao <jhsiao@amcc.com>,
	Rosen Penev <rosenp@gmail.com>,
	Christian Lamparter <chunkeey@gmail.com>
Cc: linux-crypto@vger.kernel.org
Subject: [PATCH v4 2/7] crypto: amcc - allocate all algorithm wrappers before registering
Date: Fri, 25 Dec 2026 16:27:18 -0800
Message-ID: <20261226002723.794376-3-rosenp@gmail.com>
X-Mailer: git-send-email 2.98.0
In-Reply-To: <20261226002723.794376-1-rosenp@gmail.com>
References: <20261226002723.794376-1-rosenp@gmail.com>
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

crypto4xx_register_alg() allocates a wrapper and registers it, one
algorithm at a time. If an allocation fails partway, it returns
-ENOMEM with the earlier algorithms still registered. The probe error
path does not unregister them, but devres frees the device context and
descriptor rings they point to. The next request on one of them,
typically its own self-test, is a use-after-free. With an allocation
failure injected at the third algorithm on an APM82181:

  crypto4xx 400180000.crypto: probe with driver crypto4xx failed with error -12
  BUG: Unable to handle kernel data access on write at 0xe4fbd028
  NIP [e4f9bb4c] crypto4xx_build_pd+0x174/0x83c [crypto4xx]
  [c188b7b0] [e4f9c888] crypto4xx_ctr_crypt+0xc8/0x188 [crypto4xx]
  [c188b9e0] [c035f098] test_skcipher_vec_cfg+0x3bc/0x890

Unregistering the algorithms on that path is not safe either: with
self-tests enabled, a test that started on registration may still hold
the algorithm and have requests on the engine.

Allocate every wrapper first and only then register, so an allocation
failure leaves nothing registered.

Fixes: 049359d65527 ("crypto: amcc - Add crypt4xx driver")
Signed-off-by: Rosen Penev <rosenp@gmail.com>
---
 drivers/crypto/amcc/crypto4xx_core.c | 24 +++++++++++++++++++++---
 1 file changed, 21 insertions(+), 3 deletions(-)

diff --git a/drivers/crypto/amcc/crypto4xx_core.c b/drivers/crypto/amcc/crypto4xx_core.c
index 3fc30a9e69e3..66831e33a3c1 100644
--- a/drivers/crypto/amcc/crypto4xx_core.c
+++ b/drivers/crypto/amcc/crypto4xx_core.c
@@ -976,15 +976,32 @@ static int crypto4xx_register_alg(struct crypto4xx_device *sec_dev,
 				  struct crypto4xx_alg_common *crypto_alg,
 				  int array_size)
 {
-	struct crypto4xx_alg *alg;
+	struct crypto4xx_alg **algs, *alg;
 	int i;
 	int rc = 0;
 
+	/*
+	 * Allocate every wrapper before registering anything: a registered
+	 * algorithm may already have its self-test running on the engine,
+	 * so it cannot simply be unregistered again if a later allocation
+	 * fails.
+	 */
+	algs = kzalloc_objs(*algs, array_size);
+	if (!algs)
+		return -ENOMEM;
+
 	for (i = 0; i < array_size; i++) {
-		alg = kzalloc_obj(struct crypto4xx_alg);
-		if (!alg)
+		algs[i] = kzalloc_obj(*algs[i]);
+		if (!algs[i]) {
+			while (i--)
+				kfree(algs[i]);
+			kfree(algs);
 			return -ENOMEM;
+		}
+	}
 
+	for (i = 0; i < array_size; i++) {
+		alg = algs[i];
 		alg->alg = crypto_alg[i];
 		alg->dev = sec_dev;
 
@@ -1004,6 +1021,7 @@ static int crypto4xx_register_alg(struct crypto4xx_device *sec_dev,
 			list_add_tail(&alg->entry, &sec_dev->alg_list);
 	}
 
+	kfree(algs);
 	return 0;
 }
 
-- 
2.56.1

