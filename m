Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.180
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798412063;
	b=JNDGXmxk+BcbEi9hfaB4Ol8Ymd5kJVQi1Uoqpfxb7fReDwjvHMev1/y+1EYgrUkAexpz
	 nuBwe5r+z538lf5R2z1b3vfSstf9/bU4F1iVqzF/l08Mfp7lucIcu0xyXUgLUbo3brN5S
	 ui6KPu7HlHfv3zSqNh8sdAoyZLuVoS9sp1wc3cLR94DLK2Gjwf+LoaW020kRjwRQTtbuY
	 kgJJ4vfzkPirvI10oq2aKtMIEfCIBFY4Kx1E2MPnUgAqQ/uW0rUGvoNbvddiM+/b/G8jY
	 KuFDvbpQi/ctbAtkRc/Iaxb6Ndn+phcirucQibVZc7xj+mOkM4xFmEQhLqjqNOG0Ghw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798412063;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=2RDZyxZmN1m3j0v0G6gCDxBNxCMlZOBJtRJrU2W/pSo=;
	b=m9tReKngV5hhyhs3UWjIQm8t2D+t4GG9X1FUCrOVCDn/IWcimVNNkXb2hYSqOr4QmST8
	 ivvZtxX1I7lGEZvnQkSr9cvU0njrYH4Kzo0aM6RP4j9dpU+tMt5+cgD7C0NsHMBeB7/DU
	 q/kO+IY3mm6OK1X9TG0zpxii1+EdT8Wj+4EwNBqewSYZ9mQntmcavefUwP5s9nS6j7dSW
	 8fFjasrCML71jZ86JnhHDB+IzavGvlLKkibW8RLL6YMBtgHWKQtwL9dtbQfBUcKjYgLbM
	 V+hrviEqSTDzVkr6bIAWkc0Ar8pYUn6DvdDMkk8yYaImDdAM9Gfwta0+wmQL7kFM5sg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=dHjkwE2g;
	arc=none smtp.remote-ip=74.125.82.180
Received: from mail-dy1-f180.google.com (mail-dy1-f180.google.com [74.125.82.180])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C6560606A31F
	for <linux-crypto@vger.kernel.org>; Sun, 27 Dec 2026 22:54:22 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org C6560606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=dHjkwE2g
Received: by mail-dy1-f180.google.com with SMTP id 5a478bee46e88-387486ad5abso8914581eec.0
        for <linux-crypto@vger.kernel.org>; Sun, 27 Dec 2026 14:54:22 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798412062; x=1799016862; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=2RDZyxZmN1m3j0v0G6gCDxBNxCMlZOBJtRJrU2W/pSo=;
        b=dHjkwE2g/yy86nOkpu6uvaDJf2d0sBAWo2Hy9Nwh78mKsBceSwmkEw0LtPQk7qwGVT
         uqWnMiMfostgCmNv7w2ljiGkU646zsgNj0WROIgy3y3nWTMVrD1jvw/Jp2uZ54hc0fiH
         U2mzFy4L35DP9UPHQ8+WmImZBcX7Hlqe4uOW29AkCfGzpUQ0BlGnL6zeqvC2jgHAKFAJ
         oYtZqZLRA2SGVvD7OJIT8vxCXgJ7jUr3obrLzCAGqH6QS/9QMTmtn03z1PuEDzfpJxbZ
         KCa68CI4gSY7cKZp5Q40JqekI94HP3P4V1wFhxsEV7vuoZKWP7I4ag/p88mGr7KAv/a0
         WXEw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798412062; x=1799016862;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=2RDZyxZmN1m3j0v0G6gCDxBNxCMlZOBJtRJrU2W/pSo=;
        b=q+WE7A8EEX2MAgb+yirQSWq5Pm+TdVZCs03OKVwwpXkgriuEjd+2eDVGj2wvArgoVz
         WiktzUnLIJWBz1GWT9bZcCGyiUXuHeT9k0dymF5znPoiIi8S2AEnOw+7sijX59qHRBfc
         R8qhR3NDqvpPw7jTX35O0gpZK+MttlcEf6c9j1QxxWrU356e+19pbyyrdmhQ6Wg370dB
         x3vv0P5wMt8rwVGWQ/74CYkL+gNw7YtggV7McsLcEb+hVgXOQ0hXEzV91O49jv5MfgOD
         36lfM0fff09wvOR7LMQeQGQTjo4zz3lqBsvITPg/QB0GhhUrMRjQuXJycKhygaf/GdF3
         ie0w==
X-Gm-Message-State: AB4q+uHIGTjf1j4FIEUe2cwviWNfO3Jlr008hDZJYwVzPq62Si8J5FCM
	P8OUPcPJQh9VOdpFuic47Iu341jW8l6b5zBAztBvqzbws2eCYAlktAf1
X-Gm-Gg: AZFdTZeIs+wdYeuqwiS7kC4uZMxjyINf8X0ldOBZk6uoGNQ8Ly5/UQSREmHeKZg9EDL
	19ABeCwOECzbrU5lRdW4+a3//gj4MMSIor+/BBOoaMcjaNaRkCXol9I1zE06vuMBYs4Gj3c9In/
	RSgvTLcVVhfCy75ecJC864j6uDh/CF06V4U/fTL1NrzKT4WM6yaMqeH8y9i7g52seI6NGV8cLLP
	lXkqGYTwN9IJbju49gpgycrtva/8IFqfPW0c+BQzblPAoyFDn71/UtlfsQEx1AJk7brw/Gx+LEU
	1wwJblmGNNN4fKxeLx+XTvzFGVsHqDoTHTkI5WWHMZc2eb9qUyqfrZfzHK5qvNoQvN1DcsbQPR9
	5gHPoXoCRz5qAoXYAhF/tHGJouH1J4nMhkSPAjGHLw76xIeYaN9CACKYPVCwlAQNXsR021I78Wl
	Ey7P/eJIxuFzLw0YxXoFViEJvJSDMOCvKDoCHX2aRjqoWTdqfPE3ctmiawwuB3/unGv7Q5SilsH
	YqzFRkoYg/8ja6AmtE9CYqSWuXf6klP241Blez+kpWylKCnQEm48zNfs5GMTPeJ3szbyp70iUS+
	O5xH/gctsDTUIeJzXuzt4E80STOaIB+FxmZkwIFciLYIgLkH4HSKLPJvL8NmcAr8UfIW03Vbxvf
	3fAgZdbW3J9Dw5PiJiZtMzFUZxvEv1ne60KMuRzN8xeonbVdHkGQDkFpGGbQ541vWLHJY9o40qT
	FwB4X/nn6zXgbNcMU1vgEodP4t0zXrtWBcJcOCampb/EfRfar9IJaSF1v1eu4=
X-Received: by 2002:a05:7301:9f04:b0:383:71a:2b14 with SMTP id 5a478bee46e88-38b18344eddmr24416348eec.10.1798412061792;
        Sun, 27 Dec 2026 14:54:21 -0800 (PST)
Received: from ryzen.lan ([2601:644:8000:37f::e34])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-38d38c24cecsm21165178eec.10.2026.12.27.14.54.20
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 27 Dec 2026 14:54:21 -0800 (PST)
From: Rosen Penev <rosenp@gmail.com>
To: Herbert Xu <herbert@gondor.apana.org.au>,
	"David S. Miller" <davem@davemloft.net>,
	James Hsiao <jhsiao@amcc.com>,
	Rosen Penev <rosenp@gmail.com>,
	Christian Lamparter <chunkeey@gmail.com>
Cc: linux-crypto@vger.kernel.org
Subject: [PATCH v5 5/7] crypto: amcc - fix the DMA mappings of the source and destination
Date: Sun, 27 Dec 2026 14:54:10 -0800
Message-ID: <20261227225412.63191-6-rosenp@gmail.com>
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

Mapping first means a request rejected because the rings are full has
already paid for the cache maintenance. That only happens when the
engine is saturated. The number of gather descriptors is only known
after dma_map_sg(), and mapping under the lock would do the cache
maintenance of every request with interrupts disabled.

A request with no data now completes right away, as there is nothing
to map.

Fixes: 049359d65527 ("crypto: amcc - Add crypt4xx driver")
Signed-off-by: Rosen Penev <rosenp@gmail.com>
---
 drivers/crypto/amcc/crypto4xx_core.c | 131 ++++++++++++++++++---------
 drivers/crypto/amcc/crypto4xx_core.h |   4 +
 2 files changed, 90 insertions(+), 45 deletions(-)

diff --git a/drivers/crypto/amcc/crypto4xx_core.c b/drivers/crypto/amcc/crypto4xx_core.c
index 31f544f806cf..33fedb4dd5b3 100644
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
+			crypto4xx_unmap(dev, src, src_nents, 0, 0,
+					DMA_ATTR_SKIP_CPU_SYNC);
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
2.98.0

