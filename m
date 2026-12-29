Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.53
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798537968;
	b=bQsphtWDpH6LTja6O3G4++VWLRt8zu5/u8O8ghLRwcjAM8CiJ7ArHM/zK8glIHBAJBNl
	 IC7KTjvrnQU8Od5A/MdpAIqWwYUdZifKWWrarv8HOaXEKZYBjjJ58SXnEwF0N5DnXt/dZ
	 ZkYuUw0S2YscI0XIrHGLtOlBgCxGsTxBf4MDi9XotEv9hJhsoXGRImLEneySQPa9WVR2P
	 f3Zqo3sCL4PC5ouggm+GxoxU7uFlY3FizACIYTevuqMMx9JUXsheK2rDA/81KS0knMNmv
	 s7bsW1/LXWbResu698od3mRn6eSgZ+eTml2j60cy2f1Y2tz8bkPsu/LmLJlv2x/B+pg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798537968;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=9lwehdvlljCwhHQkysRSdfYbZjwx58+pj37ePNG+loA=;
	b=arfojmmRQgzD8mKmsDLXeC/PSXKrEjQ/E1NxmoJmW98MEsmrtnS+Uw6pOxpTq7uOkF64
	 yWWgcBwQCK2uRsJAKKJzMxxMPkiDvcMRu/N/d/owd5pLSLCXpDGeCuWM8UhAFk2mQ5YM6
	 wINTrKYnqyGPvb2ARvKn1H/HXc0uHRWz1XM1nyB7S3VRlmzSpZhu+NlafVmOBqN+FLPMT
	 MH16Lry7AFD6EhnDC0AclCAFQ08PTsIf5dp7ERGVTw2av//2jzqVLvn59P5WtFUPQCMMo
	 obfpVSQYSqigwQGUfEo98nCKb7MoKKISjVJaqZItdy0M/ExlEJwe9h4onp6CjZtu/Sw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=baylibre.com;
	spf=pass smtp.mailfrom=baylibre.com;
	dkim=pass header.d=baylibre.com header.i=@baylibre.com header.a=rsa-sha256 header.s=google header.b=j0U4wtbE;
	arc=none smtp.remote-ip=209.85.128.53
Received: from mail-wm1-f53.google.com (mail-wm1-f53.google.com [209.85.128.53])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BA725606A31F
	for <linux-crypto@vger.kernel.org>; Tue, 29 Dec 2026 09:52:47 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org BA725606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=baylibre.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=baylibre.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=baylibre.com header.i=@baylibre.com header.a=rsa-sha256 header.s=google header.b=j0U4wtbE
Received: by mail-wm1-f53.google.com with SMTP id 5b1f17b1804b1-4bd8159a322so47328725e9.1
        for <linux-crypto@vger.kernel.org>; Tue, 29 Dec 2026 01:52:47 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=baylibre.com; s=google; t=1798537966; x=1799142766; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=9lwehdvlljCwhHQkysRSdfYbZjwx58+pj37ePNG+loA=;
        b=j0U4wtbE9yNv/Z0s6hxgsDL73hN4esGwHJfDU054s4wyKGgbFbnBxbrhb+CqNeDqMy
         y02oHhEm0QWxKS4Rmwo1zbQ/3qZPpNWHYuxbqsKofhOQy6fZyPlRaB9BbjaWi7vpuUU8
         TggjUMRvthQc/95T1Bbo8DZrj/QePmWrPy+9hkvbar6bzy7J3Xu5FVPxZCIadc7nYxMx
         avpWK6BnwkFQY4HVv+9IamGELTohrcITOFU9ktrfDut5dwr4uMSGfm7hTSHupwz5Uhk/
         blg2dScQxWFJ7SlkxM4eK2T0dUs0GB8Q/wynmuy+byTbuZwOVe2ZvGklCjVdr7NKJNIC
         wKYQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798537966; x=1799142766;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=9lwehdvlljCwhHQkysRSdfYbZjwx58+pj37ePNG+loA=;
        b=LOqpOryDaH++BmaLfY5xWNkfxBsNyAycX91cO7XDS4j69hUMDCOd8OcTitZZIiwPwR
         4zuh7Wl2tho5cmYhWYcILh3bqXwaiqnNas0UOjaTioKJ20rXo/KuzrZE+QaGSv6h7s2k
         OgZvbnRfWWShQcrVrb8cWaGCZcSkBGmU99XJhuqAaZ5OX/OzMNffdFdP7V/O1lbVTaaw
         gG3hdsPUcYU2AHNXAzSLaDI8beGyDPEtUc9N0dYcNAANjrQ3OmIwI/Y8JV7r0JBMgwDF
         tEFyusKIYvu1lQGu19DpdDU8JMhFDNkjseWaOxRfkTZshe8f4+tUkfhnPgHU+5zG9aYp
         3pWw==
X-Forwarded-Encrypted: i=1; AL+hErEsgIjXaMNxNmdFqucT4jczQBn+6PuY1LJjCXHi5XhXKwZ6oAmpB5JbVrUCgr4kDjH5ldFZJ5Ok5tsFefI=@vger.kernel.org
X-Gm-Message-State: AB4q+uHUMmEYDRUlCfNOoks13gSi/TMBbbv8Ck09cB0kLFT4+s8/bsBW
	zqfhbsDibkabdB90YPkVRXHxIOvOkxbbpvMKH+Dl5azTT9Fxdhy/mZuPZWicr4FHrHw=
X-Gm-Gg: AZFdTZcpq8jtCyBI0XBIb3A5RWqajcI02Rry202ZOxXZd7AFV6Un9EA2ZBv+UicuT79
	PumldJG+biRBoPaKoOrMaYDIUIWddHHG8dcMTNs3lz8KK+iuX4VFbHcWiL1IenZsLZU3zPB6QIi
	m33wlmATmOY8I6VzHuIjDoKzIxUCPvtFX4PwTsp2o1WSFJ0rqiVAE68KkEA6dWLPUJ6cLQPIIJ4
	880iWD2ApS885QoOP2YG/zWjtMF4VZYqcHBwphEBOI9jaV6WZiuFnRMZqjkQ6vRnyP35yJ+SGjV
	aVjNO0xNUAWGpKzcH9N00Q4tq7hHXXM2AjODaagUspwqFH+aU3Ymspm9uvENqgIpseJRNwPvBrA
	ojTcBpfM8Nx3uug0yJ83x/LMuvhVEVZfLQN6aQ3cikJNmPsOinhC5N/oyo7mhavQviXN7dKoYZa
	j1qv2g0ttJEmTAWrviOr6Zohei+ayCxngJANa1Ga4Etm8xLVjbw8hrWG+5BKZpDQ2uPdiWNdxPv
	hNIcoFLBI0O97vUR8CkbJBXsDueSvHQC/XYNcwOQviR0jvzd1fq4u0uzuIVvEoGh9abQ76g8awV
	qFgPbYFCGZkGcdWJTGEdNUkodyXC8tVYhMDsss5Kt1JqdJ0LuFNRGVHajeC2BuRI7pj9
X-Received: by 2002:a05:600c:3b8c:b0:4bd:90cb:d5b6 with SMTP id 5b1f17b1804b1-4bdcf8dd21dmr344728745e9.26.1798537966329;
        Tue, 29 Dec 2026 01:52:46 -0800 (PST)
Received: from localhost.localdomain ([2a01:e0a:1264:e140:4d18:9bd3:e16:ab6f])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bdc3a3fc58sm560255425e9.13.2026.12.29.01.52.45
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 29 Dec 2026 01:52:46 -0800 (PST)
From: Jean-Michel Hautbois <jmhautbois@baylibre.com>
To: Herbert Xu <herbert@gondor.apana.org.au>
Cc: "David S. Miller" <davem@davemloft.net>,
	linux-crypto@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	Jean-Michel Hautbois <jmhautbois@baylibre.com>,
	stable@vger.kernel.org
Subject: [PATCH 2/2] crypto: omap-aes - start the engine before listing the device
Date: Tue, 29 Dec 2026 10:52:47 +0100
Message-ID: <20261229095244.299598-6-jmhautbois@baylibre.com>
X-Mailer: git-send-email 2.47.3
In-Reply-To: <20261229095244.299598-4-jmhautbois@baylibre.com>
References: <20261229095244.299598-4-jmhautbois@baylibre.com>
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

When a SoC has two AES instances, a request can use the second one as
soon as it is in dev_list. Its engine is not allocated yet, and
crypto_transfer_request() oopses.

Add the device to the list once the engine is started. Remove it when
the probe fails after that, as it was freed but still in the list.

Reproduced on a BeagleBoard-X15 when loading the module. With the fix,
40 loads in a row pass.

Fixes: 0529900a01cb ("crypto: omap-aes - Support crypto engine framework")
Cc: stable@vger.kernel.org
Signed-off-by: Jean-Michel Hautbois <jmhautbois@baylibre.com>
---
 drivers/crypto/omap-aes.c | 13 ++++++++-----
 1 file changed, 8 insertions(+), 5 deletions(-)

diff --git a/drivers/crypto/omap-aes.c b/drivers/crypto/omap-aes.c
index 36047bd6b0c6..da8ddecaf449 100644
--- a/drivers/crypto/omap-aes.c
+++ b/drivers/crypto/omap-aes.c
@@ -1118,11 +1118,6 @@ static int omap_aes_probe(struct platform_device *pdev)
 
 	spin_lock_init(&dd->lock);
 
-	INIT_LIST_HEAD(&dd->list);
-	spin_lock_bh(&list_lock);
-	list_add_tail(&dd->list, &dev_list);
-	spin_unlock_bh(&list_lock);
-
 	/* Initialize crypto engine */
 	dd->engine = crypto_engine_alloc_init(dev, 1);
 	if (!dd->engine) {
@@ -1134,6 +1129,11 @@ static int omap_aes_probe(struct platform_device *pdev)
 	if (err)
 		goto err_engine;
 
+	INIT_LIST_HEAD(&dd->list);
+	spin_lock_bh(&list_lock);
+	list_add_tail(&dd->list, &dev_list);
+	spin_unlock_bh(&list_lock);
+
 	for (i = 0; i < dd->pdata->algs_info_size; i++) {
 		if (!dd->pdata->algs_info[i].registered) {
 			for (j = 0; j < dd->pdata->algs_info[i].size; j++) {
@@ -1173,6 +1173,9 @@ static int omap_aes_probe(struct platform_device *pdev)
 err_algs:
 	omap_aes_unregister_algs(dd->pdata);
 
+	spin_lock_bh(&list_lock);
+	list_del(&dd->list);
+	spin_unlock_bh(&list_lock);
 err_engine:
 	if (dd->engine)
 		crypto_engine_exit(dd->engine);
-- 
2.47.3

