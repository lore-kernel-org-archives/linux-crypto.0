Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.210.180
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797154450;
	b=vKeKAUOy9LdtOyB2OuXZdWLsf0U8aGVss0GqMHvQM5/ELXn2X9Bt0DLvnPgRQVoxp/8X
	 t8f5Q8SIh8A9/vwYH4mSYS15hUAe63aDXzMjkMOC01oxrlE4TfwUZii1OtL6vTdXg788s
	 3EIGU+uC76V9fk7rJPfpR2jpSqHFzWCGTeHZ0UFruJyyq5Rz8ZFgcSYxuj0p1GYQ56kmc
	 ebmYUutlM31LvRQNZIXjRfTIxsfXFP9E7QyDMoFGqgkg+UV6Ojekaj/X5cb46VlO2Bg+A
	 LRciJnpn4KJgYbz2x3sujiPMWF1D5tlkYSvwrAaztIbogUG4s+Z44a3D2Aufay1N5Rg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797154450;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=A6OrChL1qEd/AsJMYMjXJjC026XvMmcYBuCOphzW6AY=;
	b=YmwJ6IbmFHHUDFY1j8kcajNHbPit5/Srua+lZrlBxZBXrlevJOAd2eBIqSl/rMgw85pA
	 OzjW5VtsopyHobmF+zvtqzj8p2bdyBX6Sy+eWJxUmmQZ0aX2gfiBnk7qaTB06jtkViJGI
	 Xx/XMm8uCzGLdhgCwMvbeX89fU1fsYEz/OzbGjP1GN0kqIgEcnM9isxO7m4UdzvII/miq
	 KuR4p5EQoGRN9u4QyjU2vpphFX0EAf2eZskPBqGJbv+o0JH22WZ8hkVLRBmozivkZh/sY
	 85MCd6jxr9d3P8ScQ56ge4Nl96Ca+DrXQPb4e3Tgb4LPKceRu4Wz7pR4ApJURLB+uig==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=SRTeLgle;
	arc=none smtp.remote-ip=209.85.210.180
Received: from mail-pf1-f180.google.com (mail-pf1-f180.google.com [209.85.210.180])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 42296606A327
	for <linux-crypto@vger.kernel.org>; Sun, 13 Dec 2026 09:34:10 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 42296606A327
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=SRTeLgle
Received: by mail-pf1-f180.google.com with SMTP id d2e1a72fcca58-8d1aec63541so1291577b3a.3
        for <linux-crypto@vger.kernel.org>; Sun, 13 Dec 2026 01:34:10 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797154450; x=1797759250; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=A6OrChL1qEd/AsJMYMjXJjC026XvMmcYBuCOphzW6AY=;
        b=SRTeLgleoCGJm+3m57+Pmc1h0FoR5Gym8h0cE1TT76CIgCtY/jj0Wdwy1A+LZxn80e
         OYY03XMj1p8hFCunqYOEdR6xgRtoq3882n8wgh+RI8mVGA4rHrEPrbalUSoS5019js61
         A+n7Q5Xl2D+BhyeEo+uTTZcuCYtWRT0O9UiIszlp/c5CZ0kA0vjH8A1tf/RkHCIUsNSC
         tZ9J/4XGTJplqDjRRnU9Y0aOSTbJxelTSj+VS1IQ7szp0F4ARwrRFv2zMcnq+JaQGPtv
         KGxD3CNFS1jQSpfbesuSRQPRHchTK+R5P4sap1qDrMup191e36Jf/M9bFH64YlHgorIw
         IqOg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797154450; x=1797759250;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=A6OrChL1qEd/AsJMYMjXJjC026XvMmcYBuCOphzW6AY=;
        b=NjLtF5763QRxu4y7RWNQiikEkcuN30g/MBDM1PpMl3my2j99WFD5OZnv586zis9xWo
         /2Ot+uV8rnMV/T+dJ8NPUHWgQ/Trd08S312flNsgiRiNylY8icK7VbsiojXvZOdAzucI
         aLs/pCdlCn7bceE5wrM7YtEHj33j1ix3foZ9UbRbxDaetDUZp5JS0ItACVsO3oe6kk2c
         Gh9CEw9JtJZ+5dYI6jdYrRWFPlHhanwal8r7Tk7egZonAgVljCxQRKekBhFKY3INb/RQ
         HVOuesBtrXxE6BQ6J4EeRKVd46AOa9eU1QEBRJZ1+6XVV6xdqj6X4bQc2ohLhOHD0OCW
         FFxw==
X-Gm-Message-State: AB4q+uG6+H+hwoRHCqPPV6JZWvmZnSrPwGdoOCour/TcVEr1NwVE3Dq8
	kTIbIgYPQWy9Wts1PAxC6gacMoF3yjWOL9w/jyrYhEXydj7kLu63vji0
X-Gm-Gg: AZFdTZeTiWaAyr1KX5pnDMU/W0WiKoG5nZ2HDJ0+eVWWC180KJzyUiFSGrvwcTx64iO
	bsUsXgedTemVEwZpqSoNIV8O/ndp+eGVy8LLoGinIdN0ABgcsGO+31Re2FMYuPf11HIbsU4jNxn
	+CYKEoZhVz/HnwMvLtL0c/CxeLkXQSs2qyFIqxFi3ctIpd00+0PyWjzWnd08HiLFhSbwMgawy7A
	lWXzFEd1XOUrZE2tiOJVL21P9yTkeJPWQpkufnLM1dhyXLXkaS6m6ZjsoH75C3IuFyD+MfIBhGy
	XSQP8U/2oqCqyj0SiWn24NKh/4gDqiczNws8FlruObrHm92LJa82n9BdQ9T33Z3U7fZDeSE+3GY
	tTAlc9itT+RMMVbddQeHqG4FP6vPulK2oH0/yKl4oQ89EirwjwhpeDUHo1RJVXqj7zAAd2wr9qO
	Y2ejEWXFgf5HCqY4gy/vQnYNAz42EQ2cL6KDcFH3S4oQ+/M6AM9aKzlACFCsxAKgqaXSCliWZpN
	BWfOQR2UBKHCn99IlaXkYZU+CZ5FQ0+5yh6A5X3MtDleHawbaNCEI5F0nenfB0EwjLs8RSk6IrE
	gY/mBMWq/0L8Sy3me9n2W3EbwFDIYEpnhzvdsMxXTS9JzpKoYznNEHHYxHMKS0xzFZWE6wkGFNk
	l6TgwlRkOAJVkaBQg78JQgx6fibDXB41HU8LBHipT6nvGtytqZee57b30xCd5smY/bHxEutRq6Y
	DtxF4IhhStYC1wqquFLnM6YLng0knKCa8LqxkwnILoccBPgOcIvn7DyTri3FQ=
X-Received: by 2002:a17:90b:4ecc:b0:3b8:bb1f:8e61 with SMTP id 98e67ed59e1d1-3b8e9d2c078mr2076639a91.9.1797154449578;
        Sun, 13 Dec 2026 01:34:09 -0800 (PST)
Received: from ryzen.lan ([2601:644:8000:37f::e34])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b8bc42d334sm5782898a91.3.2026.12.13.01.34.07
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 13 Dec 2026 01:34:08 -0800 (PST)
From: Rosen Penev <rosenp@gmail.com>
To: Herbert Xu <herbert@gondor.apana.org.au>,
	"David S. Miller" <davem@davemloft.net>,
	James Hsiao <jhsiao@amcc.com>,
	Rosen Penev <rosenp@gmail.com>,
	Christian Lamparter <chunkeey@gmail.com>
Cc: linux-crypto@vger.kernel.org,
	stable@vger.kernel.org
Subject: [PATCH v3 1/7] crypto: amcc - fix missing DMA memory barriers in descriptor handling
Date: Sun, 13 Dec 2026 01:33:54 -0800
Message-ID: <20261213093400.3369899-2-rosenp@gmail.com>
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

The descriptor ring lives in coherent memory that the engine scans on
its own, and PD_CTL_HOST_READY in pd_ctl is the ownership handover; the
INT_DESCR_RD writes are only a doorbell. crypto4xx_build_pd() sets
HOST_READY before writing pd_ctl_len, and nothing orders the descriptor
and SA writes before it, so the engine can fetch a descriptor with a
stale length. The wmb() before the doorbell does not help, since
HOST_READY is already visible by then.

Write pd_ctl_len first, then dma_wmb(), then HOST_READY.

The completion handler takes an entry as finished when it is marked
PD_ENTRY_INUSE and pd_ctl has PE_DONE set and HOST_READY clear. Because
the entry state is written after HOST_READY, an engine that finishes
quickly can complete a request whose entry the handler then skips as
not in use, and nothing completes it until the next interrupt. Marking
the entry in use earlier is not enough on its own: pd_ctl is never
cleared when an entry is recycled, so it still holds PE_DONE from its
previous use, and the handler would complete the half-built request.
Clear pd_ctl when the entry is taken, mark it in use before HOST_READY,
and publish the state with smp_store_release(), read with
smp_load_acquire() in the handler. The handler can then read pd_ctl
while HOST_READY is being written, so write it with WRITE_ONCE().

On the completion side, crypto4xx_pd_done() reads the descriptor and
result data right after the PE_DONE check with no barrier in between.
Add a dma_rmb() after the check.

Fixes: 049359d65527 ("crypto: amcc - Add crypt4xx driver")
Cc: stable@vger.kernel.org
Signed-off-by: Rosen Penev <rosenp@gmail.com>
---
 drivers/crypto/amcc/crypto4xx_core.c | 44 ++++++++++++++++++++--------
 1 file changed, 31 insertions(+), 13 deletions(-)

diff --git a/drivers/crypto/amcc/crypto4xx_core.c b/drivers/crypto/amcc/crypto4xx_core.c
index a2ad8cf1d2d5..3fc30a9e69e3 100644
--- a/drivers/crypto/amcc/crypto4xx_core.c
+++ b/drivers/crypto/amcc/crypto4xx_core.c
@@ -762,6 +762,12 @@ int crypto4xx_build_pd(struct crypto_async_request *req,
 	spin_unlock_irqrestore(&dev->core_dev->lock, flags);
 
 	pd = &dev->pdr[pd_entry];
+	/*
+	 * pd_ctl still holds PE_DONE from this entry's previous use. Clear
+	 * it before the entry is marked in use below, or the completion
+	 * handler would take the half-built descriptor as finished.
+	 */
+	WRITE_ONCE(pd->pd_ctl.w, 0);
 	pd->sa_len = sa_len;
 
 	pd_uinfo = &dev->pdr_uinfo[pd_entry];
@@ -871,11 +877,20 @@ int crypto4xx_build_pd(struct crypto_async_request *req,
 		}
 	}
 
-	pd->pd_ctl.w = PD_CTL_HOST_READY |
-		((crypto_tfm_alg_type(req->tfm) == CRYPTO_ALG_TYPE_AEAD) ?
-			PD_CTL_HASH_FINAL : 0);
 	pd->pd_ctl_len.w = 0x00400000 | (assoclen + datalen);
-	pd_uinfo->state = PD_ENTRY_INUSE | (is_busy ? PD_ENTRY_BUSY : 0);
+	/* Pairs with smp_load_acquire() in crypto4xx_bh_tasklet_cb(). */
+	smp_store_release(&pd_uinfo->state,
+			  PD_ENTRY_INUSE | (is_busy ? PD_ENTRY_BUSY : 0));
+
+	/*
+	 * The engine may fetch the descriptor as soon as it sees
+	 * PD_CTL_HOST_READY, without waiting for the doorbell below, so
+	 * the descriptor and SA must be visible to it first.
+	 */
+	dma_wmb();
+	WRITE_ONCE(pd->pd_ctl.w, PD_CTL_HOST_READY |
+		   ((crypto_tfm_alg_type(req->tfm) == CRYPTO_ALG_TYPE_AEAD) ?
+			PD_CTL_HASH_FINAL : 0));
 
 	wmb();
 	/* write any value to push engine to read a pd */
@@ -1022,16 +1037,19 @@ static void crypto4xx_bh_tasklet_cb(unsigned long data)
 	do {
 		pd_uinfo = &core_dev->dev->pdr_uinfo[tail];
 		pd = &core_dev->dev->pdr[tail];
-		if ((pd_uinfo->state & PD_ENTRY_INUSE) &&
-		     ((READ_ONCE(pd->pd_ctl.w) &
-		       (PD_CTL_PE_DONE | PD_CTL_HOST_READY)) ==
-		       PD_CTL_PE_DONE)) {
-			crypto4xx_pd_done(core_dev->dev, tail);
-			tail = crypto4xx_put_pd_to_pdr(core_dev->dev, tail);
-		} else {
-			/* if tail not done, break */
+		/*
+		 * Pairs with smp_store_release() in crypto4xx_build_pd(): an
+		 * in-use entry has its stale PE_DONE cleared.
+		 */
+		if (!(smp_load_acquire(&pd_uinfo->state) & PD_ENTRY_INUSE))
 			break;
-		}
+		if ((READ_ONCE(pd->pd_ctl.w) &
+		     (PD_CTL_PE_DONE | PD_CTL_HOST_READY)) != PD_CTL_PE_DONE)
+			break;
+		/* Read the results only after seeing PE_DONE. */
+		dma_rmb();
+		crypto4xx_pd_done(core_dev->dev, tail);
+		tail = crypto4xx_put_pd_to_pdr(core_dev->dev, tail);
 	} while (head != tail);
 }
 
-- 
2.56.1

