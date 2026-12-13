Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.214.173
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797154455;
	b=sydaewrogsJFbuTJe1hIuUHCw89e6vhaeqMDIP5u5UZsqJhra/i4mtIqjr/GOmJxSm/k
	 0yDNqNj9wKF9CULp8em7+mT8VQWq1m3lCBmiEeG2A6uWQqaVf26xcrQtO67CHUdfShn7V
	 6DXIsb/Dsohh8oX35QwJaz3ye3LLYtft88fnQ8+1SUN0njCBvuTOgDRv1JGVpj4tW2CEe
	 T9+gLVDQmg4NEjaIX27xVlxkqcaDbPFkgBrt1DZbNFKDRQlXrJIADaFI2EK9pS8b1xwbl
	 VcjEKAjfQ4E9ji70Pnj/3qBIbZz1LlV2o9IDNg1sccvqfhGy4+tyNp/O832ZO5DvBLg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797154455;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=9Iqc363RyIuZEE3fXJ4tIFk4B9ptZc/5NIu1vYLP4Ms=;
	b=nL3eQnP2kBI7bb8s4vElQbM6yYyRpzZQ8rAjbj6NbiLTkK5Aoz3bdyjEMWGT5V90iwaK
	 9NGo6sS5IFAJ1r9EUtpOxKkrV+LN35d8fbEvTr9jwTBiAYHumqWn+PK82+uo+riPK46wB
	 /lmbl/USyLSsCr2ZE0/YJcqnVxGjeKwXVptB3TdDGlIeqFAQ/jpGV9fSBFU1AaeqGNTI7
	 izfY25eY/9dN0p1vMi3PuwysbXo6NanrpSUuGhi7LQkJHXKWlCCDo1AIjKfpqo/sCiJ+N
	 H0iwzvmMtV+2OI3KbKRTzrbbRyx24VRp7mxTVcL03I9ZSQamFY0HS8WwRA+pzJrcUlg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Us512vMj;
	arc=none smtp.remote-ip=209.85.214.173
Received: from mail-pl1-f173.google.com (mail-pl1-f173.google.com [209.85.214.173])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A1224606A31D
	for <linux-crypto@vger.kernel.org>; Sun, 13 Dec 2026 09:34:14 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org A1224606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Us512vMj
Received: by mail-pl1-f173.google.com with SMTP id d9443c01a7336-2f05bc71e01so13455305ad.0
        for <linux-crypto@vger.kernel.org>; Sun, 13 Dec 2026 01:34:14 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797154454; x=1797759254; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=9Iqc363RyIuZEE3fXJ4tIFk4B9ptZc/5NIu1vYLP4Ms=;
        b=Us512vMjV1f6mSMGDNIiEYybSWvkpC8PRnzoFbXyi7VWoHurfAfBP9TF9drIeVyQZQ
         8mrzSpP/UifkA1EypT1vWC3whhBgudT3WFCJB5oxevUz6oTnfMtT2Bd+AU/SHZbThX8q
         8x21wyFotSYdhq6CkIeO8o3VsEh9PC2w2/J87MfOE6thhIwpdTBV+E3Na9+tD1s4BcgC
         Z+xPwW3nCarQQNeEMXBwidn9z+FXdCg9VDAU18Xa+DR0S2aybhiqxQLvjZNlOflh+wAs
         2XuTR9jNwqHvcIwPCXGcErer+K1wr4x4oMHxVVf4lLyI3N/kHPRiUlZS7sOq0l+arUBA
         Vc5Q==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797154454; x=1797759254;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=9Iqc363RyIuZEE3fXJ4tIFk4B9ptZc/5NIu1vYLP4Ms=;
        b=gXJr+02muIUUhKbnxsZsQQPJchj3ZMRWEk/z3tUdpVti4yG+mgIb+NEtmyoL680OGi
         66xk2oVI2nwvluIPB8ZAiyZ1JNH3bhz0GRBH3JoNo0feBjtNuy3uppq8lqyiL3Be8+EN
         FFvEvQZR9vs8ZrKx8T+F7mzeTQ/DrAudmhd18ZCVigOvYzgU+45GryVskSHGttXQMBJ0
         l0zjEEVRUKsRs5q28+NRnyCEae+iEPU6qx8rx+Q1y9rLUDW2AtGrIC9oMW+OvuJ8MwZX
         15NpfhU7kpxiiqMgJGZlXTULsdNGrjJwFGr0TymlaWe/EovBN7uKEI3sTh2vOAKa2+bK
         PzfA==
X-Gm-Message-State: AB4q+uHpCM142BF5rB/ogQXtq3aj3V1JNrdEQZpC5CsbFa7g0PtdamGW
	qF8m0lC79hR3k8TaltsHuQUt9gvq+2OLmI2p3/2gSIM/lcI8wIXnvoba7PmLVg==
X-Gm-Gg: AZFdTZe99A4YaxdSU14c6XvUf+1tkX2GWPPhbOgM2TP+x4zqmcWQ6wmW6CcTnSo9xW0
	myE4TzCe4pRlQJS/7grYicViqMs4mBcSJ4re52ODyGhSn+e+qjD77guVvuIKjk0wpUfx/JiXz4v
	F2gOJV+795bDn+/RWmxgUXdCLv8J08CeK9sXa87j6HN/OA2lDUYngdfTjpVZOXuEweIslFe8Wgf
	qTpqerGcf8H7K28zZrfTE6zQUBsrGQupYuq8vrtOgwu/EgeT+Z0isK5eH3Dy7caxa13IvW4d7w9
	1W4Rr85PykpHUzbjNNP/rH3KhORZlSaUpKKyXFPESRxHAc+N3z4NXET5gv4MAm9qm/VQfLohbYP
	KvTjH4/ZRg/xEoNqfRr/j0Kd7HcbMxkeEFOZ9AYzcTgV2IrMyDlwlDhwYQyRsPsiMbvTxFPNNoU
	zHI/0JPYYW2i+xAMj7cnUQ66k8s8rd5XfyWZUNSvbdz0W9EpmWQA1VHbZdFrw/nYUc97V4vXuBu
	webkWNiR+i7vtazoK6WYdND6I74iL4zTUlhqUWK/PYEY6AlUaDrTd/im9xgc+5TjxeeWsI80j19
	cN6UP1O93R3WYXM7d/4gn1vpLtjj4WZV7NthGgzxbrdCvh8qZSkOmXVGK9enP44IEOk53npc2/A
	xDWZJ0Q00j9iVQnjbnkH3o6ayjH1E9rF3PTMAOEBI2C5JMm5osGK4OJEqVyhyBffhtefl2jNG81
	SElOyjmO5U/oSQKbQXXmK7Q5+IagCKfiaaL1T12gQS0TLBYp0HqWtgqljz/4Y=
X-Received: by 2002:a17:90b:58f0:b0:3b5:175:5aa8 with SMTP id 98e67ed59e1d1-3b8ea0101e6mr2049228a91.11.1797154453956;
        Sun, 13 Dec 2026 01:34:13 -0800 (PST)
Received: from ryzen.lan ([2601:644:8000:37f::e34])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b8bc42d334sm5782898a91.3.2026.12.13.01.34.11
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 13 Dec 2026 01:34:13 -0800 (PST)
From: Rosen Penev <rosenp@gmail.com>
To: Herbert Xu <herbert@gondor.apana.org.au>,
	"David S. Miller" <davem@davemloft.net>,
	James Hsiao <jhsiao@amcc.com>,
	Rosen Penev <rosenp@gmail.com>,
	Christian Lamparter <chunkeey@gmail.com>
Cc: linux-crypto@vger.kernel.org
Subject: [PATCH v3 3/7] crypto: amcc - set up the TRNG before registering the algorithms
Date: Sun, 13 Dec 2026 01:33:56 -0800
Message-ID: <20261213093400.3369899-4-rosenp@gmail.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261213093400.3369899-1-rosenp@gmail.com>
References: <20261213093400.3369899-1-rosenp@gmail.com>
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

crypto4xx_probe() registers the algorithms and then probes the TRNG. If
ppc4xx_trng_probe() fails, the error path unregisters the algorithms
again. With self-tests enabled, a test that started on registration may
still hold the algorithm and have requests on the engine at that
point. crypto_unregister_alg() then warns that the algorithm is busy,
the driver frees it under the running test, and the IRQ and descriptor
rings are torn down with test requests still in flight. With a TRNG
failure injected on an APM82181, each algorithm hits:

  WARNING: CPU: 0 PID: 2547 at crypto_unregister_alg+0xfc/0x158

and the module is left with references it never drops.

Probe the TRNG first and register the algorithms as the last step, so
nothing can fail after registration. crypto4xx_register_alg() only
fails before registering anything, so its error path just tears down
the TRNG again.

Fixes: f033e862a32c ("crypto: crypto4xx - use int for ppc4xx_trng_probe()")
Signed-off-by: Rosen Penev <rosenp@gmail.com>
---
 drivers/crypto/amcc/crypto4xx_core.c | 18 +++++++++++-------
 1 file changed, 11 insertions(+), 7 deletions(-)

diff --git a/drivers/crypto/amcc/crypto4xx_core.c b/drivers/crypto/amcc/crypto4xx_core.c
index 66831e33a3c1..d16a4dd95718 100644
--- a/drivers/crypto/amcc/crypto4xx_core.c
+++ b/drivers/crypto/amcc/crypto4xx_core.c
@@ -1340,19 +1340,23 @@ static int crypto4xx_probe(struct platform_device *ofdev)
 	/* need to setup pdr, rdr, gdr and sdr before this */
 	crypto4xx_hw_init(core_dev->dev);
 
-	/* Register security algorithms with Linux CryptoAPI */
-	rc = crypto4xx_register_alg(core_dev->dev, crypto4xx_alg,
-			       ARRAY_SIZE(crypto4xx_alg));
+	rc = ppc4xx_trng_probe(core_dev);
 	if (rc)
 		goto err_irq;
 
-	rc = ppc4xx_trng_probe(core_dev);
+	/*
+	 * Register security algorithms with Linux CryptoAPI. This must be
+	 * the last step: their self-tests may start running on the engine
+	 * right away, so nothing after this point may fail and unwind.
+	 */
+	rc = crypto4xx_register_alg(core_dev->dev, crypto4xx_alg,
+			       ARRAY_SIZE(crypto4xx_alg));
 	if (rc)
-		goto err_crypto;
+		goto err_trng;
 	return 0;
 
-err_crypto:
-	crypto4xx_unregister_alg(core_dev->dev);
+err_trng:
+	ppc4xx_trng_remove(core_dev);
 err_irq:
 	free_irq(core_dev->irq, core_dev);
 err_tasklet:
-- 
2.56.1

