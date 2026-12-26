Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.175
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798244851;
	b=5jmeqNnmkV0Pn2YpktMPMAuOhX1qDR6uo77az9WbKgqDdFkaHspT9dqmlW0Piy8Z6dib
	 4vT/y0OfvgSPs94ea3t6q51ziNItr+W2pt8eIINRPfPOl9WbWSrMlpHKWh6lXmzhpnJSt
	 iEACZhD2CtF1WJtiz6C9SiUxY456qHSgHAjWlrpSYugsffx/SObuAQ+HaATxsxV4Oxi+F
	 P2PsnZpxdK7tyeDMWGQYIbA34T75lmSDlrOKI06iESVxKjqvh4MdN5TuXcrRDfMh42PpS
	 HzyXjgxLMBgyPSoG+5bG7HdAfx5+HnvBtDUbTZLky6wszNoHTPOtSmu1nR7kowDLc5Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798244851;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=A6OrChL1qEd/AsJMYMjXJjC026XvMmcYBuCOphzW6AY=;
	b=QPv5LbHbXlSHVLf9CzC7VsEdh9gTcOrXb2HqAXChZtjxnC2H63SPiMqYWgGANyztPZpc
	 5O096iYaiUOEdqgiHOSFj6vVuidK2KkWcabM4b7cl5VKviZF+gpxtIUwutxUpObJrZg+5
	 hTBgZx1mE34WNWKu/6637dxkiJTpdP6zGiapyY8IZiSm+XedRp/J+a8SHtwEfcHR/PNVU
	 Jm4F9vpD5ww7Hbs5kM0H9ALQ4D4bA9i7TUJ62VbcsNOxi0LLNsz/N08zFqU5g0Bhvatdi
	 nZel3xq0dnY3U76rxseBc2GX2BTEUhs0aVdfVlUevv7zSyfrpkX/zvOQtYOPcmIEQ3w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=o6EAqXZK;
	arc=none smtp.remote-ip=74.125.82.175
Received: from mail-dy1-f175.google.com (mail-dy1-f175.google.com [74.125.82.175])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E7E4D606A323
	for <linux-crypto@vger.kernel.org>; Sat, 26 Dec 2026 00:27:30 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org E7E4D606A323
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=o6EAqXZK
Received: by mail-dy1-f175.google.com with SMTP id 5a478bee46e88-33fb4680717so5431431eec.1
        for <linux-crypto@vger.kernel.org>; Fri, 25 Dec 2026 16:27:30 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798244850; x=1798849650; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=A6OrChL1qEd/AsJMYMjXJjC026XvMmcYBuCOphzW6AY=;
        b=o6EAqXZKDiBH2yEKuCItnciIfkZWFMpmiR5wsMAJ+gcDsADNtXN2O5QRqyXgt66WxD
         IcugHkTYjEk/97lZY/BIGVGJumusnXV4V2cHv6HMI0yUSFJ3tQF5LIuCXNkyTCfhqF07
         /Hq2JoeejlttZtNTAjs9t/8R/Manfq4aCLUxD5CuLgPaG98ofyeqJ9mBiHY33O4P6zNZ
         H8zblblCtNy393WSXdxOS3v6q1HjmioJfYBr/V90SpBhb1Y8Jk5Mq694I5x0UjyH4ek8
         HIvd5VKAiboXgduxWqNY7UxDWHPlGJi+9Z92Z9nmc707ND7jB63E2476mcvAnCvFP4ZP
         8ykg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798244850; x=1798849650;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=A6OrChL1qEd/AsJMYMjXJjC026XvMmcYBuCOphzW6AY=;
        b=LLxHyWmRdjRrGddyFj8+Nym89hJpJvc8aS/G6PnT0VDr+VurDh1X9Lj4sbzhv4kLPg
         ZwX85OD8hUcgK95tlbCBLozk+vuCJNlbn3QI4ijFqn6dHn6tpVUxI2+MB0d6f1ZMaAXz
         GiWTWg6pmbB2N67LxF1GAuDMa3lkvFSWDDTdGJin1JvNBGouGyvxq4DT5C79S/wUlOHM
         AQzJQtrTp63HRawEJ+EHABwkPO/4UCJkJ//Ctb7yyl+ml+jP/p7Dd7TW7z1zSHez7jrN
         r4ts/ONLLNkLN5qbpknv69TTH90dAlR2+HrY0+pun07lJ/kw81jPs1AiHba6eS7RkacP
         Jb5A==
X-Gm-Message-State: AB4q+uGmfTEPnF6hvhdlOiTHBzgJGeqwC2NdMWPm4S3TYjYNQKYo7CAp
	fAc6d0EyJFpcS05x3OXxj0e6EQmdsjnHfvhHG6ieSQPPxuvXoTxmqWxs
X-Gm-Gg: AZFdTZfIrlvRqJe55ysLd0nRl1Q28UWmYP33Y7a/UhUzY7JMybUoX98TOY+8FbaEqNI
	C+7K52J6vgJiZcbkR1RlZdrfUB/8B+MG0xoF7WOvx+rDjMAt0bquiU032CDRDW0fieZMMTFeWlL
	7PF9uO7QRjJ5Fx28olpc6V4OG38isw2ovvkjRGykCzz9b+aE+EJhi6Z8g+Qz3ObSro0P+a5MuE+
	6EhIdq5CDGRHUPdpn0h5BoOw5O1ueQi6yT3s6tbspdtgOCchSI7e4FYNOZuZcP1HF5B7EzBnfVK
	SnqJBv+HodDOWpeLvssGP8d8BEkWcei3J/YBsfsRxBPZ6jmWutjjaRfjXbWfkQHfjAAVd+sPPam
	Hh1Xctxkwz8UqEgQf326E5ZBxgxmHavp/Kcqezu56NabTGtCnDvOG4RGjZyFZ2HwaVy2Jw6wJDq
	PMI4dpr+nRCa5ZMuTk38IbiSmyqLOu8NbjHep6dXkzPDYcg6J124Dhg1xxLf1i5wZIX6i7MyWbO
	iyOSLZKRXwAf7mRq556AtWKotcik/lx9xSvXfUMufWPIVOW9KcQvVsFkYiDdVRGDOGvEE4hvy4z
	lKyZm6gwtlvwa1CiucV2qeEoR94uOC3lEf24eqFZ9VE8MXcJ+zq1tELDPTPZNqT4yMqwyOjCQgx
	+rkrSjTXV5Ee+u6/zYdMdMzard4bHCEbW+pwnQWfEMXUgoCwyWbH3mGHiJGU9CV+iZcazE8r1/B
	VsW12FwJDufCxwJUJ81MMUHKpuwl0pVwCjIzrR6tDGUksS/MJ1qYPGSikV25Q=
X-Received: by 2002:a05:7300:2302:b0:38a:c804:4572 with SMTP id 5a478bee46e88-38b278d06ddmr18312036eec.10.1798244850065;
        Fri, 25 Dec 2026 16:27:30 -0800 (PST)
Received: from ryzen.lan ([2601:644:8000:37f::e34])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-38d3c078a3dsm2396755eec.26.2026.12.25.16.27.29
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 25 Dec 2026 16:27:29 -0800 (PST)
From: Rosen Penev <rosenp@gmail.com>
To: Herbert Xu <herbert@gondor.apana.org.au>,
	"David S. Miller" <davem@davemloft.net>,
	James Hsiao <jhsiao@amcc.com>,
	Rosen Penev <rosenp@gmail.com>,
	Christian Lamparter <chunkeey@gmail.com>
Cc: linux-crypto@vger.kernel.org,
	stable@vger.kernel.org
Subject: [PATCH v4 1/7] crypto: amcc - fix missing DMA memory barriers in descriptor handling
Date: Fri, 25 Dec 2026 16:27:17 -0800
Message-ID: <20261226002723.794376-2-rosenp@gmail.com>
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

