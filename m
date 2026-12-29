Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.43
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798533747;
	b=ExKtCpSdwmv4h0H6X+dW07D7j9DLv2ZcfsORY3wNHqsMUxF40F9ZRlff0zAp2zSc+xZW
	 vhiqUJ64qX+ji87QaNI17bmNZS4mw+VrSUPEbw1uwlCUyjhqDd6XBE94JKVqO99buAl+A
	 WG9HK2p4/xUjKFdPvAfJ52m3S9L8p6UZ8mFXJ+JB52VJsrtXSaD+QA1yJTZsrdTqaegLS
	 2lodL/nbceg2rAQal6425IhMMP7WpljEpOOKopUREbEcfYxj4oidycYZUe4/omUXMO4G+
	 5fhVgxvo/JDj9B+gSD8H6ReMAeRgIRYhJMz/w4IpXq74a7Bw4W8VRj4YBi5qjGVuX1g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798533747;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=Ds4sKgmepsOZWazll90zAMigmkxzMl5fjksXbpN6xOY=;
	b=o/7Zddrjr7QCONH8c7fPaHcPrRGtiWeQWfnUawsFPoXe069jvF1e2C7bZC8/pnr0uGHR
	 POEUINrWqU3Q68Do3KFSGCp1LKvJfg373Z8AHYEgXVr9KZ+IqtkwVitlY75IhL5pxcN0G
	 K817H0HLDrkuqzrcSEHldu6vH40MgLrhkH6MFBbkM+sM2HMnU+gkwdQ0+WeEn8kfKXIKi
	 aoFT+bzOmR0+yFfJff2GrSMIJhZVLhXBCsuG2/n3GOBuzavqkg8OHMISWirYtU0eSy/uv
	 OAmtTGV/BGEEnJcSIgKhD4pfIJZaqqSuhUceh2f8TsMNB52tnBlaZ2x9DSKLh0vkRbw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=baylibre.com;
	spf=pass smtp.mailfrom=baylibre.com;
	dkim=pass header.d=baylibre.com header.i=@baylibre.com header.a=rsa-sha256 header.s=google header.b=jTCYOadI;
	arc=none smtp.remote-ip=209.85.221.43
Received: from mail-wr1-f43.google.com (mail-wr1-f43.google.com [209.85.221.43])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C00EA606A68F
	for <linux-crypto@vger.kernel.org>; Tue, 29 Dec 2026 08:42:26 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org C00EA606A68F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=baylibre.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=baylibre.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=baylibre.com header.i=@baylibre.com header.a=rsa-sha256 header.s=google header.b=jTCYOadI
Received: by mail-wr1-f43.google.com with SMTP id ffacd0b85a97d-4f152bd44b5so2649974f8f.1
        for <linux-crypto@vger.kernel.org>; Tue, 29 Dec 2026 00:42:26 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=baylibre.com; s=google; t=1798533745; x=1799138545; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=Ds4sKgmepsOZWazll90zAMigmkxzMl5fjksXbpN6xOY=;
        b=jTCYOadIZgyYW4GJ5WlTPu1HS8uRyCgf8fCzr1vgvFtW+f3/YI4C7S1vGSS80GpQdx
         dc//ujd6bjIFJx3ARXnjHX/3oPHUb3phfaEUwlzYz9hGYg3vvzHOeYYfMA5vBYQTLSZ9
         P6orTAJFFKkALHX6gnjVId8MaR1xs5Nb2HWjN2w3vOGcyhDJgFVjuzESYWwlkHFyH3sK
         1F950WMK+dpUS8tUF2r1Ei+wZZmmndtmwBd1LAeAeksQuYFBWCkOVVeScM3cdRDx9ImJ
         u8VqlX/B46z3BnG8zZJ60QP8qJFoOEbpA8hKHD0WlL1rawsFxi6mtmJ0aBXics06JQaV
         08kg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798533745; x=1799138545;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=Ds4sKgmepsOZWazll90zAMigmkxzMl5fjksXbpN6xOY=;
        b=nW/+u/BIlewhITR/cynIw9sS62Zcg6g7O0DUjhR/H1TPmqWPWSzWmfdBrOh40xEjos
         FFhOm0X8Lov6DSbsjZ1V/6gvG9IwwvCgCBbV5yBMIGDql6Qfzy0BgXjURrRkFRTPIPVI
         AowQXVfnKMexPNA3kmgjWujQIBXjEaC28Z/WuqUVBJJtzo9gYflfLy7u3CvDWMSyf/0D
         s6JSUOu9jkAhkwvwp3Kyri4pgkxGjSexhFBEAtZfjX0hyWIWxn0Db4MfPRj2Fhcze3CL
         6Kp5olYq6ocSZbzDacEJi42lfuVOfmYdtXnGcup725fqvU4f9qQZjcOuojdJ93IpuCZw
         Uvjg==
X-Forwarded-Encrypted: i=1; AL+hErEzO1btfy189SGlGyzR+G7M6Q2i2PXbRU55O15+FlfukR8tbhdPUsqI47yINrOdQdlEWKqAVW6lJ/dWlOA=@vger.kernel.org
X-Gm-Message-State: AB4q+uGyh07RkUyc7KvH88L3U3naw6X8fAEVlZb/YHrJKR/KH7MtfnrE
	QswQ8rKTugdah2ZhlrSfkP70RfklHiUYCnqvNu7XyB69oAPOnse+6+tJI8/WAX/nt3Q=
X-Gm-Gg: AZFdTZe7F1+dY39TVUW4eMszHKbQTNnQzVmecXuaXpO4s5N/fTrcj4xYUE6ngZe7l3j
	YFcfTf6xDYv0pqRvyU3d/IUFexoOIPxdc1i9nPkzDu0EzRWOXysqzU/4Yl/qGL8X7Xp6W+Kg32Z
	0PieinLZN1cSjjPbhz4XtXy/obq9oVh1JVaYHjWx3LOZ9D8bCysbrZtoLVYObnIQT+WQGWCR3Lw
	ZTqKDZFBj5LZ9JVtw6zDswz2nwCIgup4Z7a527RwGF5W3duxY6MvUWFh5GK6mVs9Zpb0jKH5Gey
	1G2MnZuuMH865SH046i/gcSi6E4N/oR6a1tTtWc5QmrPAumNXbnBioh+Cs4oNj+ry8jo6BFXU4Y
	3v1Y/7WEzBDPNbNfB1vZqclZ34257fX21WPhz574M37hxgzwKcrztrZ6Lo9zQNdVuIAoSme21em
	aJUwW/s6267tTwrqLBqh3e9mZ3ChLJAyEPTXON5awTHw/CJZicfKdWKewiXLjx9jhJvTpq1jukn
	qU6nXBqtpgEDUUg4d8hZgU8PYAGyZQSFx0PPpSIjZuGCmnKjInFnmHZx6sk08GTTBvo5Qy7fZOX
	bs0lGibTJlNm7r86psaaDJG0E6egC442N5VORFUf6/cqttKLPZuCcQBvqPK8nZTpfiRJXnFt1ZZ
	1DmpN/3b+7qZLhA==
X-Received: by 2002:a05:6000:240c:b0:4ef:fae8:75cb with SMTP id ffacd0b85a97d-4f00e0e0c6bmr35157387f8f.47.1798533745278;
        Tue, 29 Dec 2026 00:42:25 -0800 (PST)
Received: from localhost.localdomain ([2a01:e0a:1264:e140:4d18:9bd3:e16:ab6f])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4f13e47cc58sm39350605f8f.36.2026.12.29.00.42.24
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 29 Dec 2026 00:42:25 -0800 (PST)
From: Jean-Michel Hautbois <jmhautbois@baylibre.com>
To: Herbert Xu <herbert@gondor.apana.org.au>
Cc: "David S. Miller" <davem@davemloft.net>,
	Iuliana Prodan <iuliana.prodan@nxp.com>,
	Chenghai Huang <huangchenghai2@huawei.com>,
	linux-crypto@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	Jean-Michel Hautbois <jmhautbois@baylibre.com>
Subject: [PATCH v2 3/3] crypto: engine - do not wake the pump only to go idle
Date: Tue, 29 Dec 2026 09:42:26 +0100
Message-ID: <20261229084222.252318-8-jmhautbois@baylibre.com>
X-Mailer: git-send-email 2.47.3
In-Reply-To: <20261229084222.252318-5-jmhautbois@baylibre.com>
References: <20261229084222.252318-5-jmhautbois@baylibre.com>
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

Without retry support, crypto_finalize_request() always wakes the pump,
even when the queue is empty and all it has to do is clear busy.

Release cur_req and clear busy after the completion, and wake the pump
only if a request is waiting.

On an Amlogic S905X with amlogic-gxl finalizing from BH work, 512-byte
cbc(aes) requests take 20.9 us of CPU instead of 27.3 us.

Signed-off-by: Jean-Michel Hautbois <jmhautbois@baylibre.com>
---
 crypto/crypto_engine.c | 20 +++++++++++---------
 1 file changed, 11 insertions(+), 9 deletions(-)

diff --git a/crypto/crypto_engine.c b/crypto/crypto_engine.c
index c644e20ef04c..706eb884e8b9 100644
--- a/crypto/crypto_engine.c
+++ b/crypto/crypto_engine.c
@@ -37,25 +37,27 @@ struct crypto_engine_alg {
 static void crypto_finalize_request(struct crypto_engine *engine,
 				    struct crypto_async_request *req, int err)
 {
+	bool wake = engine->retry_support;
 	unsigned long flags;
 
-	/*
-	 * If hardware cannot enqueue more requests
-	 * and retry mechanism is not supported
-	 * make sure we are completing the current request
-	 */
+	lockdep_assert_in_softirq();
+	crypto_request_complete(req, err);
+
 	if (!engine->retry_support) {
 		spin_lock_irqsave(&engine->queue_lock, flags);
+		/* The completion may have freed req, only compare the pointer */
 		if (engine->cur_req == req) {
 			engine->cur_req = NULL;
+			/* Nothing queued: go idle here, do not wake the pump for it */
+			wake = crypto_queue_len(&engine->queue);
+			if (!wake)
+				engine->busy = false;
 		}
 		spin_unlock_irqrestore(&engine->queue_lock, flags);
 	}
 
-	lockdep_assert_in_softirq();
-	crypto_request_complete(req, err);
-
-	kthread_queue_work(engine->kworker, &engine->pump_requests);
+	if (wake)
+		kthread_queue_work(engine->kworker, &engine->pump_requests);
 }
 
 /**
-- 
2.47.3

