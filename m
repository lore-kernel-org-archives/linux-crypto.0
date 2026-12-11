Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.216.42
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797029358;
	b=hPUoB/iMoy3s72QDhu2kNgdIWQkpSYNe2q/v/PGKBsZTtMSIdFuJr5ZpeApiq1n1ba73
	 5y2/qyzg6XMUj/WH8YbcNtLo/xNU2i3cBQ7Bn/VJR6jJDODzidObUvLFQsR0fdA/SEpHJ
	 E3xMMB1Ti83IxhmlRwBUOiG0t0qvj6WzGEfHWkGykE7wA4LXgYU2mG3+/gSNMaWG/UazK
	 O4e2Q0TvCv9zRu1Tfit0SVnkifmdNyshwFlFSrY9uWhXvs9Thp7pB+WdOUXCYBAMd4NTv
	 XYN4o2rBnBQR+v6Y6hLxMrh1+7vusUNXS27FoxK5WHSNO84r2chsXQdvGmpYR8uMwHA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797029358;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=vpxSUhUS/IRbA1J2I5XpTImxUWYhV24MyCil6RsEz4Q=;
	b=DfPC47Ad11x5N55XPmrd7VcwhYEqZqxkqSCJCksyI/R7cDdOauzmt69c4Vcfllk3a6IC
	 unIiZIJbqHkk/f+xpq/l7mQFA1J8Dy0e4UQ9CS4GobHahdGbxVRRELi+vqOEZRRkb074w
	 r3etqbERmFxbU3PE5a9XzEveJzeYrlaepcqk4sf0TA32CIqOlA8GMAlpjb8zPUjBCYBMt
	 T8OSuAY/LSyilGRZvkJEuq5k4bEoYTNViEII53OrCYRJLoWieiX2LEgAS5Nllg+Uuacd0
	 eb0O19/lbC3gAf0b+CYn/ntPoIrNmq96xo/qA0WuT22s2gwtyhY554Eag3e/DSendxw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=dYWRexIi;
	arc=none smtp.remote-ip=209.85.216.42
Received: from mail-pj1-f42.google.com (mail-pj1-f42.google.com [209.85.216.42])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7D318606A6A0
	for <linux-crypto@vger.kernel.org>; Fri, 11 Dec 2026 22:49:18 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 7D318606A6A0
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=dYWRexIi
Received: by mail-pj1-f42.google.com with SMTP id 98e67ed59e1d1-3b59eb092f9so1466469a91.1
        for <linux-crypto@vger.kernel.org>; Fri, 11 Dec 2026 14:49:18 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797029358; x=1797634158; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=vpxSUhUS/IRbA1J2I5XpTImxUWYhV24MyCil6RsEz4Q=;
        b=dYWRexIiPo9/KYLKa4sYnpfNWE9F6F5RQ9Outj4VH4jCFimFopc9hKRSH3myR3GMi3
         0GTN5ID0Om7vsIWKnqSSJIm3smxG6F6XLqX6/I+vqNs4bVhLtoByg52dRPe0MOPXuq6G
         NGORQiyttWagHeMq2+bjABhazEE7HFNWMYNuV6hi3mpqVKbhTWquiSY0WT3NRTAZQA+g
         /K9rCNVVqgBUInReNrbfb4l2sqi4UkBRRP14tv+yhnr7eYDNqim8Lz00Jr7MoUFadu1b
         ohLZJW3fePcc2P+Ca0ndMl+jRujihfxteHl1GnsCTrlwIgVALmlNHdarAJNouY2fENFb
         rEXg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797029358; x=1797634158;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=vpxSUhUS/IRbA1J2I5XpTImxUWYhV24MyCil6RsEz4Q=;
        b=RLE+UXuzDXKp4PajeeCUnW1qYgcHtSv1xV7XEIPomoKzjXDfghiywdpBk6CWRYyv2A
         31dfin+BXdpZzwaXqb4F6bhoglFvixSexyA9cVctCr1l/LFRWtXKlOMoD8BD62GY4lYT
         zf1yBX+jWhk91ovR2Lo8pwbSkA9ond1DZV8eHPIXZBikHmsAhvtiYERq9AYZ9swWQvAK
         G4a6kPq6DxQSBUd3v/3QYoZcmnsk8a7ba/HKBsTYmGhWVyGHNhuPxxGTTXmOAW+8Y83Q
         yQChMLhKymY9IHp9tVMq0Q6u7sokNEzrdDQsH6dzRGi6Qypf2c3VoW4HYohLbfSu330V
         /KcA==
X-Gm-Message-State: AB4q+uFcv1Wn/i1hggTS4Qeg5vIDkZX7K96A1Nu4zdQrgL7k2G8diC1Y
	ZB5FyOQGN+sYPWuIRMesoRJBIFX5Jb2zPrOEqv8/A9s8e9iDlaq/a1J2
X-Gm-Gg: AZFdTZdBul6o0h4SR0vrklhqLbab+KhtdunUQ5G8RxjNSRolKjv+iWhVZoNTF5QlNaX
	HJC3rRZYDkxpWUfUwrqBedteitToiAzsy7ATh5HtCNGui+0BYDAqyya8XQDWIBkMF5RvRQ3rkfg
	LR46HpSWoBQyGRCZNf4rSowZQypNqiJ4Hpg2v0wZd24xnXBBUHi5O3fa5r4HsHCZ1EOHQOqwOLc
	hS0EyufEw7FwCiTqKf8aoEZJ5OuNA3AfRBnUxjXgBOyZ4QwGfOXr//Vm5UFIjfsn4doUzLzFByf
	MVQvEaYQBERgDkVkWvOGnjU5eSfYTWakpQwwDqG1iBRoaLnDMRp6yulTjFTT/H9+83lz0dhuLWa
	Y4zW4z2wFn2ELA8Vpy9ah9GOZyOqXEY9dLKkHKDej8CPnwx9qBZ/RJQan4FOlJFEljgpXOUoXY3
	WZbicT2iKNNDYXZRxU1Ex96gQ+8d8WbnDtUVgQwrrOlHj+jFRwMOrdkHyIVVPDRRZx1EmOFs9zL
	M+xnithV4YzJUlXzIperf76Y6B0qLh64jXwUIIjQd1bVrWKH1oeNqzTKrrnJSh3kN+rx+DtivQd
	TZ8sGREBSB0Kb49um+qf1so+jDIc6p/W22TH5nE4cgBCMfVtPSO+Xknc//oa2QFlzOeuT7yyU2+
	IxSyDc7glabtLzxQFAGkV4cuPSKUHCsSRCddBP49SWFdOBjzcIQj7vfp45ryw52hHyIGyyZlfN2
	V6G47ONSWRjF1na3mFRais+1uXZQRNrBBmPH/H92ZB5a73t+uxYDQbzbLsPAtx
X-Received: by 2002:a17:90b:224f:b0:3b4:b1b6:3989 with SMTP id 98e67ed59e1d1-3b8dd49b0aamr233479a91.54.1797029357842;
        Fri, 11 Dec 2026 14:49:17 -0800 (PST)
Received: from ryzen.lan ([2601:644:8000:37f::e34])
        by smtp.gmail.com with ESMTPSA id d2e1a72fcca58-8e7f28459efsm2613109b3a.52.2026.12.11.14.49.16
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 11 Dec 2026 14:49:17 -0800 (PST)
From: Rosen Penev <rosenp@gmail.com>
To: Herbert Xu <herbert@gondor.apana.org.au>,
	"David S. Miller" <davem@davemloft.net>,
	James Hsiao <jhsiao@amcc.com>,
	Rosen Penev <rosenp@gmail.com>,
	Christian Lamparter <chunkeey@gmail.com>
Cc: linux-crypto@vger.kernel.org
Subject: [PATCH v2 2/7] crypto: amcc - allocate all algorithm wrappers before registering
Date: Fri, 11 Dec 2026 14:48:54 -0800
Message-ID: <20261211224859.570943-3-rosenp@gmail.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261211224859.570943-1-rosenp@gmail.com>
References: <20261211224859.570943-1-rosenp@gmail.com>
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
index dd3d946c64c6..a029b34a40d0 100644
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

