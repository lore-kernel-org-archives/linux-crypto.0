Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.182
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798412060;
	b=Cg2zniYmZnfFn03n/w5U319vZokZbcfAK6UGsBTIjzRPvf7PPzLz7EEers+ChnJD0kEW
	 UzQ35OrPkRLulEZlVs0EscVBYSjMjqYObqPX5w3smNdbcy213or56uExZELfEY2xeCfu1
	 RFjk+Zg0IbQQvrrgB839ot5tGLfZPOTnalZ7b7EktMmwE9gXGv0DA/L/jt1IpWNjdnUjg
	 zSVFTnU/VWlX3kT/PnFz/kSzFJ4GSKM4YPRKHFe38Hli1cqS9xuFu147io3CoAbAxXEzA
	 1hgmRZadBUmBOyl24BmaNBIw+bbSk+p7PZk/jsLZycTOtzYb2rYvhCJCylCzJk7pflQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798412060;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=qJZmkU0Jrq1pFbMwP9mSafOQlzte+dhKKYHENOHovCc=;
	b=kySjJt57SfcCGZ4wcn1gq8rAb8XcgaTiGErz5debAH6LleV3whyRZlUwWSQWrj+rO4E+
	 fJ2rmPVgU6UG0q3ua0YDp97LcOFGPMe0MjjE2MHFMYTgkGC0WH9wz+kYJn7q8Av9K/pD+
	 X5gUS2kU7FQv2hDJefy8MXkCSwUxI/lwTUU0L75FYZ4mx8NPutWwQVJY3ewEK4anTbdgb
	 MBCQF5VJXw23KH7nQbUEk9yBt1cVyfGaceYPmMYKBLm7XoYKGu4u+UvQ1geRZNnQicgs8
	 4f7/21Rkebb/E7QwH4hqJvUv+QQ309fsByG2B08y8GgFDObe0uO0tF4FsDCOzSP1S9Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b="F3p/IcZN";
	arc=none smtp.remote-ip=74.125.82.182
Received: from mail-dy1-f182.google.com (mail-dy1-f182.google.com [74.125.82.182])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6EA5E606A331
	for <linux-crypto@vger.kernel.org>; Sun, 27 Dec 2026 22:54:20 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 6EA5E606A331
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=F3p/IcZN
Received: by mail-dy1-f182.google.com with SMTP id 5a478bee46e88-38a3a7cb097so9083305eec.0
        for <linux-crypto@vger.kernel.org>; Sun, 27 Dec 2026 14:54:20 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798412060; x=1799016860; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=qJZmkU0Jrq1pFbMwP9mSafOQlzte+dhKKYHENOHovCc=;
        b=F3p/IcZN5nPvHGmWha5BwfbpAiuXZb/B0kwTPoRwSLHtZ2c73x9kmA9xBkHFJX/I63
         JSPlUbUEeXXLKbXsl7UNN+Qbz14cT8OMely0TYk7NU76AqsYIG3RKfK6bBwGdLFzHkfi
         dB5+lVZGi7W2LEOrQUds9Yc/uYlc39DbQ8g+nwuAOcprGs563QG5yCq6+Ti/tasD1se9
         A6gZ7e/N8WVFa7VNK3f1i7JPV5gfWZfmqxbn2oc04mCI20mL8UbqCOMuuC7pPDJusBxA
         FqO2rnues+Lfg3WdptOlK8+y7EyWQ6GCJlO327Tix0/aKAxi/mRdHU9JCFAyFgI+1PCN
         oq0g==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798412060; x=1799016860;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=qJZmkU0Jrq1pFbMwP9mSafOQlzte+dhKKYHENOHovCc=;
        b=RoqCsMbT4a2XI6W6hDA7VUtttRjUDDUoE32Jrjp/KlX/Qghf9ir6+V/taWiYAzSlgP
         xRl14LBoPpudfsK6Fp3oKfvoTGTz1OFbmVq3wHJOmW/3dfKHBhxcPZiYNDk/Yda3buyy
         qj7opYdyqY3eyahOTWHwoo9J46sB3NSigqxER3AmyLSHWT3vKtIhNfuVMtC/AWLxfZx/
         n9Jh3TDSMkcHQY2pGfwoxblhJF5LpQtZFhUDxMWxWQI6tztkHy/bYjlHVJssOnSdAsVu
         Hy/f0fi0882HcsVk2M/NcRm6fqVicw5T+Lb5OGjsbwV2AnMuY5xm8wNzQXo95vfPmfzC
         0Kxg==
X-Gm-Message-State: AB4q+uF5ttH5ctR4MSKuEEDDZn+CwmPlN9jbhcgkgJU7/D52Dtjt1iWn
	VQA1y8jd2nJG6W244+B04gKVB9nVU09oKnEOFWOeJVa1OEIEMeiJ47gA
X-Gm-Gg: AZFdTZdA5xmhpVT9mmhuSuvXlQduah6Ork5S6HpgvVMWMhwnyLq0wQf+rZLkSonu0X5
	QfH3cabMcX/dWP4M7zvX0V1GVWRMuNj4Z70qHktfIwN3QWKvHNmXk6BcB1r33wPabQOugb0QKhB
	lt/W9x+8JLBibeIOu2jqlXQF7+AqbWj5dHX1YNMMU1HLE8yWzgIJxDRftxdC/Oxx2SncON0GWvR
	K4mozGO71Xlt62tZSbdNJfmkFj193u6KqefmCzwvRMeyJenESmINVGR2DGksWIfhJafchZ/XeqP
	N4OidPfT6yFmkjfg0VHHbcERLd96DAuvJuIB0v3/+s+ubcf7dOdfODlsAVs85fSj0T8qcF6T2DX
	XWx+kw9CFAeKCuLEI6vtlVmu8EiCZ5R0Pdo1Xdq00eBeP+aQyBHx0JYQdQMdzB8d4abZKlDUd3p
	c5t8lp6JwW3ZQmnhQdjWJXFlT2+hT/7/5ygvdgLFYYOBAJcStkzp5tdlvu3I3B0ms7UhR9zt5x4
	NjK7sLRe7PSV6p0n5cRSBwAM8hRHi9VZNsIB1upyuAZc15FNWisey/qU+zJjIYj+tEe0inuQK82
	6E7nF2qpwcStzpeghkkFbGn5u0wW7WD0ZF8g7t2lGFORrs8GElCs1IWxXlBoOphlrWSSX4ZcRA1
	3L+ZZ2MqOSbW68i/X/ClnFF3bRgH0m4YHxGFtLKkhuS1Ly2yJKwKMlmBxv64Y+P+ss+rKJytkhZ
	9lxAbk2+vVnAjI9xd6p7XIn/LNYVf2YQfGSPvdEmZV4rmYLm1JoeXMB5v4Ygc=
X-Received: by 2002:a05:7300:f60b:b0:387:4916:5f2c with SMTP id 5a478bee46e88-38b27958d57mr26003588eec.31.1798412059556;
        Sun, 27 Dec 2026 14:54:19 -0800 (PST)
Received: from ryzen.lan ([2601:644:8000:37f::e34])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-38d38c24cecsm21165178eec.10.2026.12.27.14.54.18
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 27 Dec 2026 14:54:19 -0800 (PST)
From: Rosen Penev <rosenp@gmail.com>
To: Herbert Xu <herbert@gondor.apana.org.au>,
	"David S. Miller" <davem@davemloft.net>,
	James Hsiao <jhsiao@amcc.com>,
	Rosen Penev <rosenp@gmail.com>,
	Christian Lamparter <chunkeey@gmail.com>
Cc: linux-crypto@vger.kernel.org
Subject: [PATCH v5 3/7] crypto: amcc - set up the TRNG before registering the algorithms
Date: Sun, 27 Dec 2026 14:54:08 -0800
Message-ID: <20261227225412.63191-4-rosenp@gmail.com>
X-Mailer: git-send-email 2.98.0
In-Reply-To: <20261227225412.63191-1-rosenp@gmail.com>
References: <20261227225412.63191-1-rosenp@gmail.com>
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
2.98.0

