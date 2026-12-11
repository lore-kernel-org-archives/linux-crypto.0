Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.210.174
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797029359;
	b=FkuBFwZH8hzU+8UkRavJ+ypURPnR3FxOiB/krW2Xu6MnHQ8sEHTkkMI0MADockwT/jae
	 LxaGcf4uoQjuNtPX8I4EwvubxKLk4O4SfVi5R+owdvvjaCU6wvfTcjzeGT/bJjEGweYhR
	 Xy+7GxnsW5WTomgn9+8kk8C7OUQP/anlzN+a8wJbtJs9205m/Ttw/zdyS+hycid8Z8Zhq
	 3kDTL5bbN0POcjUh/YJRtQgkVXxdbAdvSU62sZkW6/F/s+qnePEtG5f6vHN4/QidhbmND
	 9KJJCNo9yxPKE/RAxyhtZqYgLK+5XRX2URGPdVXpfKfQx7r/ytViGMRIIyBcKDk489g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797029359;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=50AuEemdrRd2503/xD3Y3UdGyWGT/OoTcsCoajiJmL0=;
	b=qopcc4uKHLgOYDIY+V6H95vVFSQMlkONgLRzYJ2nxjXuB2K8GHf3nc1FpogCi0lsyC0x
	 PtUmov4nTnC0us4J9qhjMpkjbnMk1md+dXPTX/Fat+bFHXnlFBsVjIcv2q1ZrJ12jsVGZ
	 pV0kDXwPchk8UUblilkRcg9PFwUyTkDJttUi6De3sRL0YMVBTA+WzaVYpmov1YNAUXNVR
	 p3YNdRRw2aEI88uq7XQzGEamLVifpnW5YPECaPcqCiala/RfQ/I+sEB9mbi2xfO1Uage8
	 Hb6nhR+og33UnPVbE/X/7F3SmJBcnyV5PMqPKB2d+hf+iN4DsfwxTm1xjSMdd5zbEZQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=hBv9EqYO;
	arc=none smtp.remote-ip=209.85.210.174
Received: from mail-pf1-f174.google.com (mail-pf1-f174.google.com [209.85.210.174])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7F5B760A6F44
	for <linux-crypto@vger.kernel.org>; Fri, 11 Dec 2026 22:49:19 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 7F5B760A6F44
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=hBv9EqYO
Received: by mail-pf1-f174.google.com with SMTP id d2e1a72fcca58-8a4c72951b8so959775b3a.3
        for <linux-crypto@vger.kernel.org>; Fri, 11 Dec 2026 14:49:19 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797029359; x=1797634159; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=50AuEemdrRd2503/xD3Y3UdGyWGT/OoTcsCoajiJmL0=;
        b=hBv9EqYOtNHQ8Ne1v0B1EFoHQ0JPoKAp2KbK9Pj1NLcvgGnJoKxHJqNFY5S4nQreMh
         JUrbZXhzKMWIfK7FLqVCPYGXcnN+53mIRigYE3IibJzwFpepDHdIGhRCqEuWuzTOKIuc
         8PIut29YMxHPtm3wtV/EPlgWQerPN7cuytdGy4rD+Yf6ieMmYMyF8F6UwCb2pV92EnO4
         Dv6UEexaa7PTcQO3PvGFea4SaXfDTIq8d0Xt6Z8lO0k85jjc1dQjZf2VkwjvINk5i1v4
         96u6up/XSTx3ZSWUbun3kDnmV53I8nm83G8KywoiimUiFlhIIRVT0PujjKFyzeuFPhKw
         DjKA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797029359; x=1797634159;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=50AuEemdrRd2503/xD3Y3UdGyWGT/OoTcsCoajiJmL0=;
        b=n5bGZCJYQxFsiu3ERVQOyNtk2ntPs1Idab76jbk0y5nOdsYhEoMpXe2Gep5iC09k8o
         3NFpqGyBdjZD1kkjaGyWMo1HSboErHB/CgYNf+O7ipSyGBhJzBTLMsE1xUgMjlnMqQu8
         pG35t3+VPNZ+i1uEFEl8f++zW85ZtVyBTdk2IwuuR5AIpo0RPuk6dnJpW88qUfrL+fjH
         1+n2sxf7nq+WzxwZn03TgX8Lqq1CR4m5FF7GwH42tgZXiYaxunZ/cxjz+mNcTM9T1ycU
         vSSP16XtKib3Zy9FX2VnaAtIK9w1B+izrPHYY5BC4EFlvlzNZ7vXeMuO+THUpY+Q/p+n
         DK/A==
X-Gm-Message-State: AB4q+uHwnpl+qibn3h6ARsQ2056hjZHJ2SXgGwanlJqEOaDUMFaJGWeF
	FkO0cKRQUCm0hMd/+p4Z6n/pHwSEJ7jGMJ5Qw8Cz0RhpjN2kTTdvmQvcIysomw==
X-Gm-Gg: AZFdTZdFjRUzOM+r0j2CYBbA2gPWMQ1YfYhMP1LVjDXzSoe0V/supejJbpcQpbMu/LJ
	QbbzLbeVi9kR/nSquC+GClUpm/GXJEF5tMu0GqSX7z49vApN5c+q7u70UG99tiT8J6+EXSvD0hQ
	9E003sbzYGVUhvGNkpK7uilpqXM94uF5jELSGmkpZVFKtzyfaE5hK18eB79lKg+njpQIhufQM6v
	9UMMZiGYL/7D7X3FtogDct7NJqsIWG4d/nPsU+OcwTm9zy1zD7A3VPX5D240ilsChKQ2aixB0FO
	fI6oYu7CcizJlNwmnalpyMjopIsrvcuuA9n8GYD2ARouaB2vYZ7VRxoLx0SW63wJ6LxyOQj39t3
	h44kqU7TnSD6i9q4oQly2hUVY7011ZXKZsSvoBuN9y+L6yJHWfcXPO2Ao2D5YpyAmfY473HDhhI
	/dLMNdJsBbA7vswg0rN6fkw7Zbs7QebSo0sUJDo3DLLUwz1F9xA2npJGXt9xCJmfbEflLo5HdL1
	2DbNLodJQwiaF66mXTv6Vt56V8O3f74PjIIZ+VUewt21RLoNZ/mDAgmMYLmhAo/JpXNlvLqGY7U
	32m5OCR8NYx8g0UfMtDQp+d9mC28o+VFV3B6fjgWqHAKumnTJRVO8ZD9IqrdM0qfxjm2j9/+dPz
	4t1gVLbSXloyb6ngjXOVY1kW+TvhAEyKSJuF+MgTyC26ccBA87eZ/4D4Q/dTVl+qH8N2A0bZqSy
	mUPGgf1KmcQxRB7p7H5Ii5D+6kPgzj2xfAYf/xbJogKZTdxWis7Y1Nap5CdBcGxPcVKFQI5cEKL
	sLY/65p
X-Received: by 2002:a05:6a00:e8e:b0:8e0:cbfa:350d with SMTP id d2e1a72fcca58-8e7c809a440mr3560597b3a.26.1797029358865;
        Fri, 11 Dec 2026 14:49:18 -0800 (PST)
Received: from ryzen.lan ([2601:644:8000:37f::e34])
        by smtp.gmail.com with ESMTPSA id d2e1a72fcca58-8e7f28459efsm2613109b3a.52.2026.12.11.14.49.17
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 11 Dec 2026 14:49:18 -0800 (PST)
From: Rosen Penev <rosenp@gmail.com>
To: Herbert Xu <herbert@gondor.apana.org.au>,
	"David S. Miller" <davem@davemloft.net>,
	James Hsiao <jhsiao@amcc.com>,
	Rosen Penev <rosenp@gmail.com>,
	Christian Lamparter <chunkeey@gmail.com>
Cc: linux-crypto@vger.kernel.org
Subject: [PATCH v2 3/7] crypto: amcc - set up the TRNG before registering the algorithms
Date: Fri, 11 Dec 2026 14:48:55 -0800
Message-ID: <20261211224859.570943-4-rosenp@gmail.com>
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
index a029b34a40d0..bb91b70dfb66 100644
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

