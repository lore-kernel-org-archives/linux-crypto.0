Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.214.180
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796263673;
	b=CnC9SOw4hJoTRVl4TbVFP9eRrn60oXPYSH8K35lOe+wZfYBeSWcToAguADEqCs9qMAM0
	 BJkW+J9Z7otThp7HbRivS/1CDLamkaLYM8qlFPcHdKUgneUdn9oatdCwVS/c2/EPhRbVj
	 /C1qsu1QErGNAFbRPgN0IFzp2wNiZmDFAC/9pMLw7nrvQpb1Yz1R6JwsfI5kEqAkaMVJ7
	 xRojv2tPmZNi6cx8l/D3wV9Ihit69FzHK9LUqBq7rulxFv+AbTjVY8lne3EfuTdGR9pVi
	 3c+1vQQ/+XJbad4CHlgu9N3Ii4NKlkTUTcmW/2Fgnw+r1luThzPRv+pW/jF/PxlJE7w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796263673;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=5R4aOIvcTaHNqIiik4I2q9YZvuD45M8QJfO6QqLG2/c=;
	b=B1sxRZewnfCqXOduoI1chUx1XuImcQSppimAp0aUQenzgoU8Zn8zmQDtQlN+c9+Jgf9H
	 W1jrt0fpukSyf9o54lmOJxIUo+RtSf6CRd8VqSSgQ0mUor1ZYSuXb0wYYKvWwQ8tBw6ne
	 hNkHykQked+nxSKM+lJgSxF6yj1KUrUvCgzLaNKVD1Y/My9F7ydC6wTcjKb/RtUeyiWJj
	 kOSpfJlKQqHfJYPLJszINOOBXCA23fVQYB4/lZlkSYFKYTfKLXzdAoqzFiD9wtro7jeuM
	 hlBWSMPj9nudl/wggbiytfIgSTGHbqxiAvOzFmFIr0U+Hewhpr8hKPivmQGP7RvaXlA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Pe51DKpD;
	arc=none smtp.remote-ip=209.85.214.180
Received: from mail-pl1-f180.google.com (mail-pl1-f180.google.com [209.85.214.180])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E5886606A322
	for <linux-crypto@vger.kernel.org>; Thu,  3 Dec 2026 02:07:52 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org E5886606A322
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Pe51DKpD
Received: by mail-pl1-f180.google.com with SMTP id d9443c01a7336-2f04bea9a93so121244205ad.3
        for <linux-crypto@vger.kernel.org>; Wed, 02 Dec 2026 18:07:52 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796263672; x=1796868472; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=5R4aOIvcTaHNqIiik4I2q9YZvuD45M8QJfO6QqLG2/c=;
        b=Pe51DKpDXRVugnGmzNppapS8dXb6RkKiTX3PYZMAipYyiVmhCOp1GwL85AJXQp+bqO
         rLFyPXVXC5mnIO33D351kS0p1piV2/OOvO+pf/X36TnO/QdQPbjaUXqXU0rSnzgszUu7
         TPVI0M3Plwj0UKgAfNjev069rbqIBp61qoEd7lYrleF3KRryHnaprkgMlgYFS75OaGKT
         bnWMXeu+6z2hUMIjbK4JNuGwh2DBwHSIiig5rPiFz7bNdJyBAwIztoHNlszFL1EpYeK8
         KJ0GadSUQSkSobb9/8Q2G3KfCr0USOOj9Q/NGz+JzUWxgitNIqTR0FoyzMfuNaFFwtHb
         +jnw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796263672; x=1796868472;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=5R4aOIvcTaHNqIiik4I2q9YZvuD45M8QJfO6QqLG2/c=;
        b=ls07kwp3w4R5DRrJZapVNqxlaWtJVTzeqCVUdUHjFCXBjDLflj796WRapGFHTc8+ek
         hq7j8wtlJpN/UNDhtG8aSmMx7020gp29oWXb06QWPksQM+YmyUQfYFBN7Nq4r3wv2dOK
         HZ77CkujIh3zWwQ2jAsRU8UxyQwm5k5q6gJLKXc9ACUdKk6m4/A3dLEsDnlhSdCTlb9s
         vSLNhlDIiDdJ214QzvNQSRbgtH2ngRW/p/Ef/gDuFGzKY/OawlJIyQWJByAODmCRZQqt
         WBn9+jo6flyXWvPnfMGkN2bu+Ym8doapDyS0cOt1UtyC/POZrJxpYi/8afTyFdjHPe8v
         8MqQ==
X-Forwarded-Encrypted: i=1; AL+hErEOFqjoNdmEO/X22S4ge6dghwr5EN32Wbs2aWWw30mGUSWIcp/zdxUSA3GuEHbFBS3M/pP7m2T4pK+COKQ=@vger.kernel.org
X-Gm-Message-State: APuU4Z+763fpOBjUSiUsix6UHS+zADv3kAQu9L0bAXAXuryfEHR7j1+h
	/jUfQ5n85W8frtlFS9Y3Nhngv8v6nUW6MRoeIv/7WeR6pfsOiMfuqd3J
X-Gm-Gg: AZFdTZdx5kNOKW7GNO7I3+qlAct8Z/h8UToeHg8imc8IaOv4ykW7WNoWLi20asCZMHO
	t8teKYxcwQhMihm6BNVrgAR463A6pu3/cNEW/prdtYa7gavWCAqtJenZNo5vbaUsPQ+ryp8EhjX
	kPnmo2GrfKYUOsSbMe8hoDCkFIe8LNt7zGxk68XyNeSoW1jG34WGje6SyE9c4S7jRg95oJl6rPt
	GW7bGwjlBHeM0BXsvgDkdtjEP1vwCfjDNOL2z285WMd3su9klX1dlGhOFNh0mh13PS3qvH9BUKw
	18qqOfWvYuytHyk5MuCb38j5dC3GAg0Sl84tIJBM5ln10O53aHT9dbsZtx5LKHPv2nlS7Uq+Bxn
	u+Gz6EU+27JQLuDbAxTUPHVGRGyGkJY5svj23Y6+ojiEXhRnaFYDDQDCrO83sst6GFqev1ZsZFZ
	NNy5015l+Al36EvSnXali/4ctPJ/0pjyd8m14JpcxUKCpXGDL+XoYC6DU/JTKvS6q+mp/L4p3j/
	HgAHHVsPDnVOdKxKfpwTRexXoEP9bydZBgbETvT2Iv3Eid3cVZJ9cVhxd2ZRYXiogBobUt16AeZ
	Dag1Ss9eXPJWXWVf/2UDh+mETX53oNJec0pRnxuibAZxXnWEo9w3wXdOV+soW8CUNEKoAUSWSwp
	BZUTRI8Vxx7EFmpUvMvsFUsvIk68NLYQOKxc73VTrAAnsDNnysxh+wVdUzBgpMPe/9+Qzb4tz9A
	RjtA==
X-Received: by 2002:a17:902:fac4:b0:2ea:de20:51cd with SMTP id d9443c01a7336-2f03f1cf438mr318361555ad.9.1796263672040;
        Wed, 02 Dec 2026 18:07:52 -0800 (PST)
Received: from ryzen.lan ([2601:644:8000:37f::e34])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2f0b58fce71sm157752485ad.45.2026.12.02.18.07.50
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 02 Dec 2026 18:07:51 -0800 (PST)
From: Rosen Penev <rosenp@gmail.com>
To: Srujana Challa <schalla@marvell.com>,
	Bharat Bhushan <bbhushan2@marvell.com>,
	Herbert Xu <herbert@gondor.apana.org.au>,
	"David S. Miller" <davem@davemloft.net>,
	Rosen Penev <rosenp@gmail.com>,
	Boris Brezillon <bbrezillon@kernel.org>,
	Arnaud Ebalard <arno@natisbad.org>,
	Russell King <rmk+kernel@arm.linux.org.uk>,
	Romain Perier <romain.perier@free-electrons.com>,
	linux-crypto@vger.kernel.org
Cc: stable@vger.kernel.org
Subject: [PATCH v2 1/8] crypto: cesa - clear the IRQ affinity hint before freeing the IRQ
Date: Wed,  2 Dec 2026 18:07:26 -0800
Message-ID: <20261203020733.260995-2-rosenp@gmail.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261203020733.260995-1-rosenp@gmail.com>
References: <20261203020733.260995-1-rosenp@gmail.com>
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

Commit 8dc981ba2fad ("crypto: cesa - remove irq_set_affinity_hint")
dropped the calls that cleared the affinity hint on probe failure and
removal, on the grounds that the IRQs are devm managed. devm only calls
free_irq(), which does not clear the hint, and __free_irq() hits its
WARN_ON_ONCE(desc->affinity_hint) when it finds one still set. So
unbinding the device, or a probe that fails after the first engine's
IRQ has been requested, triggers that warning.

Clear the hint from a devm action registered right after the IRQ, so it
runs before devm frees the IRQ. Switch to irq_set_affinity_and_hint(),
which is what the deprecated irq_set_affinity_hint() wraps.

Fixes: 8dc981ba2fad ("crypto: cesa - remove irq_set_affinity_hint")
Cc: stable@vger.kernel.org
Signed-off-by: Rosen Penev <rosenp@gmail.com>
---
 drivers/crypto/marvell/cesa/cesa.c | 18 +++++++++++++++++-
 1 file changed, 17 insertions(+), 1 deletion(-)

diff --git a/drivers/crypto/marvell/cesa/cesa.c b/drivers/crypto/marvell/cesa/cesa.c
index f0fec5b3ccba..9913c850a861 100644
--- a/drivers/crypto/marvell/cesa/cesa.c
+++ b/drivers/crypto/marvell/cesa/cesa.c
@@ -415,6 +415,13 @@ static void mv_cesa_release_sram(void *data)
 				   cesa->sram_size, DMA_BIDIRECTIONAL, 0);
 }
 
+static void mv_cesa_clear_affinity_hint(void *data)
+{
+	struct mv_cesa_engine *engine = data;
+
+	irq_update_affinity_hint(engine->irq, NULL);
+}
+
 static int mv_cesa_probe(struct platform_device *pdev)
 {
 	const struct mv_cesa_caps *caps = &orion_caps;
@@ -518,7 +525,16 @@ static int mv_cesa_probe(struct platform_device *pdev)
 
 		/* Set affinity */
 		cpu = cpumask_local_spread(engine->id, NUMA_NO_NODE);
-		irq_set_affinity_hint(irq, get_cpu_mask(cpu));
+		irq_set_affinity_and_hint(irq, get_cpu_mask(cpu));
+
+		/*
+		 * free_irq() warns if the hint is still set. Registered after
+		 * the IRQ, so devm clears it before the IRQ is freed.
+		 */
+		ret = devm_add_action_or_reset(dev, mv_cesa_clear_affinity_hint,
+					       engine);
+		if (ret)
+			return ret;
 
 		crypto_init_queue(&engine->queue, CESA_CRYPTO_DEFAULT_MAX_QLEN);
 		atomic_set(&engine->load, 0);
-- 
2.56.1

