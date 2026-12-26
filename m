Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.48
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798244856;
	b=wckOKZmR51YTskwaRVbwPGiPVwo003LsHi4b8D7RAJdLmbTt3e+XGXuGyT3YjedrARhS
	 FfF+xJFO91xHwGOGH3tcFnCiXMdCHfJnQszZAt/K0FXNQFJa3AbueWl6rb0OgX7SQogZW
	 G0TBTOm8DuGy9tt9+tr0crpZZM7XzlcTMIrxcOtujwCKvL7z6FvMCKvaw6cbu5tridCNX
	 r+Yt5DWa7zCHhe4Sx89TDbhBcl6NT78n9MLExpkH4EURKVHPA5x/gf4DRGZy8fcnEsFfY
	 SV1K+rFQehgbJTG0JyA/jJ+euQg4sL36anbIevYHfQSHxr+vyRsEnRHbEGcMKjn0x4w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798244856;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=P6bbd23UO2wG/L3yj3+JEkiEl+iYDgjF773PRGc3e94=;
	b=iWRivZr8ZII7gNOzjJUDA7ACNnx+VT2EeSPk39vYbQPNIMK2/eIjTRqNJTIa2KGd6Z7z
	 JxCNj5urmtwpKDXoN8q2cAXTXyvBf+R0jfmelLkdykMyNpSNE2jFYraq2lAXDNJX+rSyP
	 WTR9QQDGm6FbjYzbnFkrEOCl3TUeU2MPT/mwVVdD1+AUoxYoJm750x5dhS8tRgg89jkmV
	 SIIjClPQFeUOLqRcoyxE66CZzB1UoNWrVKWexUe0FWP5TgIVCUIaYkuGKTH33aqTl2fez
	 2unZ1HQLGay996n22ds1a9DalyWwusL/XYNlhu4PP1SyKTw7YFu3dBWoqg8L2RDzAVA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=gaFaRpus;
	arc=none smtp.remote-ip=74.125.82.48
Received: from mail-dl1-f48.google.com (mail-dl1-f48.google.com [74.125.82.48])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A0190606A31A
	for <linux-crypto@vger.kernel.org>; Sat, 26 Dec 2026 00:27:35 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org A0190606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=gaFaRpus
Received: by mail-dl1-f48.google.com with SMTP id a92af1059eb24-1b546061d58so3099651c88.1
        for <linux-crypto@vger.kernel.org>; Fri, 25 Dec 2026 16:27:35 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798244855; x=1798849655; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=P6bbd23UO2wG/L3yj3+JEkiEl+iYDgjF773PRGc3e94=;
        b=gaFaRpusqJjDCsGDISfHLAUQDdUOGzZnmwl1MFXM4O1w5GjW+1T0xNAyx3TX2ztyqW
         27fufchJs/OLriKR0/KOamzg7pP1FLksQ/kwIUQKiUCDqKluEzEubyEuFMwNnYEHqU5y
         12aeocWZyWQu0X+Lf6VwTnsUfNtKg4+Dm2DZojtNsbreMoZOOkLsg5lisKS76JJFRlQo
         YkAORYa4te6zI/0mUqlfX9dj3ADXM8v5zCAgDsXlyOAlrktzDUdTU/qs/Pye5BQ98VBG
         pPoSlZBlIQxzvAYdm65fU7Uv6ZIwEdHW9acB3QH+3P+ErV5Rwleez0aeEGuOhN1aA5SS
         yKjw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798244855; x=1798849655;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=P6bbd23UO2wG/L3yj3+JEkiEl+iYDgjF773PRGc3e94=;
        b=p1aOokLong7YkE7k33gS4fLsBKwRsf84R4GpdKRgqaQa6WdYsIdxHw8UK7SxPljLeN
         +xVi83PsrWfZ54qGVx6SSDdLffFl/kfTiPn7vHdSu53rR37nGK+PUlB6kP0n+3Xt8yaE
         c4fcIzHbdl6SOLIvQxCjOhtDBohsqpTeUSIbAq04KE+FAi+tih012BipAwsJ9s4RXEAy
         e3YMlaJsvEGCvGdDgcKhVUiRlQXwJy2beLcJX/HckhsOEOBsjwMsuJqFgGfkUAGllC1q
         m8pBNCtmiw0w0dOk65IQphoFHhXRmajUvSZBB76vyCSwvJ3LKgJPd+KOURj1ZmZ+HVsd
         mU8g==
X-Gm-Message-State: AB4q+uFDC7S9J9tFfttf9XUzGYKZQULbi/IWb+tI1AruVUcHa4UNkgmY
	FFL1Bzwbz1n/9KPClcFQx4w8iUHJbkkFViDw9IRbx1uNT5QMXOSAKgch
X-Gm-Gg: AZFdTZfJ03vXruKOY26mKYmnwDs+PvBnkxPJAGXpDZ/ZoQ5SOYosdlOWGN7HmpMAukF
	5W8jMOxL5eZ4w6n3OZTRBMK+JQLb3pmFjfFKhpyDbKCD3bVDLZ9orR5wHoD42imSZWTCzKnlZff
	BYLRr9AD8L4VeGEw+iWNWhhf80jhwVCrtXtlVmnS2nD9OHwZWpe02EOiuBHMvAwlH7iI4Tf4MaD
	eXX2bbnjhP4x/Do1Xy2v2m8qp5640moopbilhPYNwS33BgXeiRlJqBrARhiICM57ZDrt4TgVEyu
	haRdmm36jgrp/1HoFFVaTNaTN8chzhX5fr98e3iGYz5wY7PAkMgSBCPsShUwbPvP5ZMh44VepEq
	auYeNoX6CjqG1u00+mJuNQOOOKUxy5M2QBP5zsFiViBTzCZ/ZVuh9M4mEmLFOI0b8/hVGO1LrPb
	dNgsTqT439VoHg6/EALAMQ8ugvEykEXHhEIe/qORLQ4pavA/ZVUhTDEzsN0JbQulcTI976K6STw
	wm6KKsd+XBxqjeCXrVghLb23Au50rGfzKaZ9IK08N6jRCsmQn7haXh49ieL39GO29r5enarh37I
	Fz9u4scHcXKb4t92BqXVLnb864vJziAREwxffTEwg1KYG5TRV2f8i6CB6RHi2J8QMBfpp/1D1vb
	VHvd2h8vHllAnsuuyIBuJJq6UWcUU+lM7sHPreH8lg3DDx7FMptg3wFQdrQxE68g1c7oG5y8QTE
	AwsXEq7Zv5bpsWRn8R1WSbhKStmQJs7b1FlKLkcSPfWW8a9MYZbclPBZ8/e+eSg7dWQ0CjJ/Zfx
	1ZMKig0
X-Received: by 2002:a05:7300:dc11:b0:387:4cfc:7ea0 with SMTP id 5a478bee46e88-38b181e75efmr16763860eec.2.1798244854582;
        Fri, 25 Dec 2026 16:27:34 -0800 (PST)
Received: from ryzen.lan ([2601:644:8000:37f::e34])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-38d3c078a3dsm2396755eec.26.2026.12.25.16.27.33
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 25 Dec 2026 16:27:33 -0800 (PST)
From: Rosen Penev <rosenp@gmail.com>
To: Herbert Xu <herbert@gondor.apana.org.au>,
	"David S. Miller" <davem@davemloft.net>,
	James Hsiao <jhsiao@amcc.com>,
	Rosen Penev <rosenp@gmail.com>,
	Christian Lamparter <chunkeey@gmail.com>
Cc: linux-crypto@vger.kernel.org
Subject: [PATCH v4 5/7] crypto: amcc - fix the DMA mappings of the source and destination
Date: Fri, 25 Dec 2026 16:27:21 -0800
Message-ID: <20261226002723.794376-6-rosenp@gmail.com>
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

crypto4xx_build_pd() maps every source segment with dma_map_page(),
but the mappings are never unmapped. The destination is mapped
DMA_TO_DEVICE and unmapped DMA_FROM_DEVICE with a different length,
and none of the mappings are checked for errors. The non-coherent
4xx DMA ops make this mostly harmless today, but it leaks mappings
on any setup that tracks them, and CONFIG_DMA_API_DEBUG reports all
of it.

Map the source with dma_map_sg() and the destination with
DMA_FROM_DEVICE before any ring descriptor is reserved, so a mapping
failure has nothing to give back, and record the mappings in the
pd_uinfo so the completion path unmaps exactly what was mapped. The
busy and ring-full error paths unmap them again, with
DMA_ATTR_SKIP_CPU_SYNC, as the engine never saw the buffers. The
source is always unmapped with DMA_ATTR_SKIP_CPU_SYNC: the engine only
reads it, and the non-coherent 4xx DMA ops would otherwise clean it
from the dcache again on every completion.

A request with no data now completes right away, as there is nothing
to map.

Fixes: 049359d65527 ("crypto: amcc - Add crypt4xx driver")
Signed-off-by: Rosen Penev <rosenp@gmail.com>
---
 drivers/crypto/amcc/crypto4xx_core.c | 131 ++++++++++++++++++---------
 drivers/crypto/amcc/crypto4xx_core.h |   4 +
 2 files changed, 90 insertions(+), 45 deletions(-)

diff --git a/drivers/crypto/amcc/crypto4xx_core.c b/drivers/crypto/amcc/crypto4xx_core.c
index 31f544f806cf..e70a44252fde 100644
--- a/drivers/crypto/amcc/crypto4xx_core.c
+++ b/drivers/crypto/amcc/crypto4xx_core.c
@@ -477,6 +477,30 @@ static void crypto4xx_copy_pkt_to_dst(struct crypto4xx_device *dev,
 	}
 }
 
+static void crypto4xx_unmap(struct crypto4xx_device *dev,
+			    struct scatterlist *src, int src_nents,
+			    dma_addr_t dst_dma, u32 dst_len,
+			    unsigned long attrs)
+{
+	if (dst_len)
+		dma_unmap_page_attrs(dev->core_dev->device, dst_dma, dst_len,
+				     DMA_FROM_DEVICE, attrs);
+	/*
+	 * The engine only reads the source, so there is nothing to sync
+	 * back. Without the attribute, the non-coherent 4xx DMA ops would
+	 * clean the whole source from the dcache a second time.
+	 */
+	dma_unmap_sg_attrs(dev->core_dev->device, src, src_nents,
+			   DMA_TO_DEVICE, DMA_ATTR_SKIP_CPU_SYNC);
+}
+
+static void crypto4xx_unmap_pd(struct crypto4xx_device *dev,
+			       struct pd_uinfo *pd_uinfo)
+{
+	crypto4xx_unmap(dev, pd_uinfo->src_va, pd_uinfo->src_nents,
+			pd_uinfo->dst_dma, pd_uinfo->dst_len, 0);
+}
+
 static void crypto4xx_ret_sg_desc(struct crypto4xx_device *dev,
 				  struct pd_uinfo *pd_uinfo)
 {
@@ -501,18 +525,14 @@ static void crypto4xx_cipher_done(struct crypto4xx_device *dev,
 				     struct ce_pd *pd)
 {
 	struct skcipher_request *req;
-	struct scatterlist *dst;
 
 	req = skcipher_request_cast(pd_uinfo->async_req);
 
-	if (pd_uinfo->sa_va->sa_command_0.bf.scatter) {
+	crypto4xx_unmap_pd(dev, pd_uinfo);
+
+	if (pd_uinfo->sa_va->sa_command_0.bf.scatter)
 		crypto4xx_copy_pkt_to_dst(dev, pd, pd_uinfo,
 					  req->cryptlen, req->dst);
-	} else {
-		dst = pd_uinfo->dest_va;
-		dma_unmap_page(dev->core_dev->device, pd->dest, dst->length,
-			       DMA_FROM_DEVICE);
-	}
 
 	if (pd_uinfo->sa_va->sa_command_0.bf.save_iv == SA_SAVE_IV) {
 		struct crypto_skcipher *skcipher = crypto_skcipher_reqtfm(req);
@@ -541,14 +561,12 @@ static void crypto4xx_aead_done(struct crypto4xx_device *dev,
 	u32 icv[AES_BLOCK_SIZE];
 	int err = 0;
 
-	if (pd_uinfo->sa_va->sa_command_0.bf.scatter) {
+	crypto4xx_unmap_pd(dev, pd_uinfo);
+
+	if (pd_uinfo->sa_va->sa_command_0.bf.scatter)
 		crypto4xx_copy_pkt_to_dst(dev, pd, pd_uinfo,
 					  pd->pd_ctl_len.bf.pkt_len,
 					  dst);
-	} else {
-		dma_unmap_page(dev->core_dev->device, pd->dest, dst->length,
-				DMA_FROM_DEVICE);
-	}
 
 	if (pd_uinfo->sa_va->sa_command_0.bf.dir == DIR_OUTBOUND) {
 		/* append icv at the end */
@@ -655,7 +673,9 @@ int crypto4xx_build_pd(struct crypto_async_request *req,
 	unsigned int nbytes = datalen;
 	size_t offset_to_sr_ptr;
 	u32 gd_idx = 0;
-	int tmp;
+	dma_addr_t dst_dma = 0;
+	u32 dst_len = 0;
+	int src_nents, nmapped, i, rc;
 	bool is_busy, force_sd;
 
 	/*
@@ -674,15 +694,16 @@ int crypto4xx_build_pd(struct crypto_async_request *req,
 		|| req_sa->sa_command_1.bf.crypto_mode9_8 == CRYPTO_MODE_OFB)
 		&& (datalen % AES_BLOCK_SIZE);
 
+	/* Nothing to process; there is nothing to map either. */
+	if (!(assoclen + datalen))
+		return 0;
+
 	/* figure how many gd are needed */
-	tmp = sg_nents_for_len(src, assoclen + datalen);
-	if (tmp < 0) {
+	src_nents = sg_nents_for_len(src, assoclen + datalen);
+	if (src_nents < 0) {
 		dev_err(dev->core_dev->device, "Invalid number of src SG.\n");
-		return tmp;
+		return src_nents;
 	}
-	if (tmp == 1)
-		tmp = 0;
-	num_gd = tmp;
 
 	if (assoclen) {
 		nbytes += assoclen;
@@ -702,6 +723,27 @@ int crypto4xx_build_pd(struct crypto_async_request *req,
 		}
 	}
 
+	/*
+	 * Map the buffers before reserving any descriptors, so a mapping
+	 * failure has nothing to give back to the rings.
+	 */
+	nmapped = dma_map_sg(dev->core_dev->device, src, src_nents,
+			     DMA_TO_DEVICE);
+	if (!nmapped)
+		return -ENOMEM;
+	num_gd = nmapped == 1 ? 0 : nmapped;
+
+	if (!num_sd) {
+		dst_len = min(datalen, dst->length);
+		dst_dma = dma_map_page(dev->core_dev->device, sg_page(dst),
+				       dst->offset, dst_len, DMA_FROM_DEVICE);
+		if (dma_mapping_error(dev->core_dev->device, dst_dma)) {
+			dma_unmap_sg(dev->core_dev->device, src, src_nents,
+				     DMA_TO_DEVICE);
+			return -ENOMEM;
+		}
+	}
+
 	/*
 	 * The follow section of code needs to be protected
 	 * The gather ring and scatter ring needs to be consecutive
@@ -729,25 +771,23 @@ int crypto4xx_build_pd(struct crypto_async_request *req,
 			((PPC4XX_NUM_PD * 15) / 16);
 
 		if (is_busy) {
-			spin_unlock_irqrestore(&dev->core_dev->lock, flags);
-			return -EBUSY;
+			rc = -EBUSY;
+			goto err_unlock;
 		}
 	}
 
+	rc = -EAGAIN;
 	if (num_gd) {
 		fst_gd = crypto4xx_get_n_gd(dev, num_gd);
-		if (fst_gd == ERING_WAS_FULL) {
-			spin_unlock_irqrestore(&dev->core_dev->lock, flags);
-			return -EAGAIN;
-		}
+		if (fst_gd == ERING_WAS_FULL)
+			goto err_unlock;
 	}
 	if (num_sd) {
 		fst_sd = crypto4xx_get_n_sd(dev, num_sd);
 		if (fst_sd == ERING_WAS_FULL) {
 			if (num_gd)
 				dev->gdr_head = fst_gd;
-			spin_unlock_irqrestore(&dev->core_dev->lock, flags);
-			return -EAGAIN;
+			goto err_unlock;
 		}
 	}
 	pd_entry = crypto4xx_get_pd_from_pdr_nolock(dev);
@@ -756,8 +796,7 @@ int crypto4xx_build_pd(struct crypto_async_request *req,
 			dev->gdr_head = fst_gd;
 		if (num_sd)
 			dev->sdr_head = fst_sd;
-		spin_unlock_irqrestore(&dev->core_dev->lock, flags);
-		return -EAGAIN;
+		goto err_unlock;
 	}
 	spin_unlock_irqrestore(&dev->core_dev->lock, flags);
 
@@ -774,6 +813,10 @@ int crypto4xx_build_pd(struct crypto_async_request *req,
 	pd_uinfo->num_gd = num_gd;
 	pd_uinfo->num_sd = num_sd;
 	pd_uinfo->dest_va = dst;
+	pd_uinfo->src_va = src;
+	pd_uinfo->src_nents = src_nents;
+	pd_uinfo->dst_dma = dst_dma;
+	pd_uinfo->dst_len = dst_len;
 	pd_uinfo->async_req = req;
 
 	if (iv_len)
@@ -800,28 +843,22 @@ int crypto4xx_build_pd(struct crypto_async_request *req,
 		sa->sa_command_0.bf.gather = 1;
 		/* walk the sg, and setup gather array */
 
-		sg = src;
-		while (nbytes) {
-			size_t len;
+		for_each_sg(src, sg, nmapped, i) {
+			u32 len = min(sg_dma_len(sg), nbytes);
 
-			len = min(sg->length, nbytes);
-			gd->ptr = dma_map_page(dev->core_dev->device,
-				sg_page(sg), sg->offset, len, DMA_TO_DEVICE);
+			gd->ptr = sg_dma_address(sg);
 			gd->ctl_len.len = len;
 			gd->ctl_len.done = 0;
 			gd->ctl_len.ready = 1;
-			if (len >= nbytes)
+			nbytes -= len;
+			if (!nbytes)
 				break;
 
-			nbytes -= sg->length;
 			gd_idx = get_next_gd(gd_idx);
 			gd = crypto4xx_get_gdp(dev, &gd_dma, gd_idx);
-			sg = sg_next(sg);
 		}
 	} else {
-		pd->src = (u32)dma_map_page(dev->core_dev->device, sg_page(src),
-				src->offset, min(nbytes, src->length),
-				DMA_TO_DEVICE);
+		pd->src = sg_dma_address(src);
 		/*
 		 * Disable gather in sa command
 		 */
@@ -838,10 +875,7 @@ int crypto4xx_build_pd(struct crypto_async_request *req,
 		 */
 		pd_uinfo->first_sd = 0xffffffff;
 		sa->sa_command_0.bf.scatter = 0;
-		pd->dest = (u32)dma_map_page(dev->core_dev->device,
-					     sg_page(dst), dst->offset,
-					     min(datalen, dst->length),
-					     DMA_TO_DEVICE);
+		pd->dest = dst_dma;
 	} else {
 		dma_addr_t sd_dma;
 		struct ce_sd *sd = NULL;
@@ -898,6 +932,13 @@ int crypto4xx_build_pd(struct crypto_async_request *req,
 	writel(0, dev->ce_base + CRYPTO4XX_INT_DESCR_RD);
 	writel(1, dev->ce_base + CRYPTO4XX_INT_DESCR_RD);
 	return is_busy ? -EBUSY : -EINPROGRESS;
+
+err_unlock:
+	spin_unlock_irqrestore(&dev->core_dev->lock, flags);
+	/* The engine never saw the buffers, so there is nothing to sync. */
+	crypto4xx_unmap(dev, src, src_nents, dst_dma, dst_len,
+			DMA_ATTR_SKIP_CPU_SYNC);
+	return rc;
 }
 
 /*
diff --git a/drivers/crypto/amcc/crypto4xx_core.h b/drivers/crypto/amcc/crypto4xx_core.h
index 294a57b77733..cdd40bb7d254 100644
--- a/drivers/crypto/amcc/crypto4xx_core.h
+++ b/drivers/crypto/amcc/crypto4xx_core.h
@@ -65,6 +65,10 @@ struct pd_uinfo {
 	struct sa_state_record *sr_va;	/* state record for shadow sa */
 	u32 sr_pa;
 	struct scatterlist *dest_va;
+	struct scatterlist *src_va;	/* DMA mapped source */
+	int src_nents;
+	dma_addr_t dst_dma;		/* DMA mapped destination */
+	u32 dst_len;			/* 0 if the scatter ring is used */
 	struct crypto_async_request *async_req; 	/* base crypto request
 							for this packet */
 };
-- 
2.56.1

