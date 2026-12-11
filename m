Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797009407;
	b=Ob+hSsgEhze1zVADYR8AyBAJcjrn3XWkM7lTtjPDLcIo7n9W9+4XcLQh8DeEyzDCOVMg
	 hesHsBmh14+o5On58t8CcdoUXbUB6h/GJlJCdZ87mHM8G8XTdLbygMl+JG+CFlxp8J2Zo
	 cPBI4g8jzqrd8i+OxiNiktKNNdN7pt0u4E3TbIuxAaGujqz0Uk7H+WX3bDgEcpMpUYsml
	 sxCVC2kwCRttGi6j5OsPGMcSRRg25sWg11sTR2WRO6R4TiHryQlWE+VbEcsPfSKbBjDCI
	 x0jVIhT+Me3lZeLP9N0QJ23kMOxCVimP5DiyuQJM5vs1eSLG1MoPdUQNrZcb5vpjipA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797009407;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Transfer-Encoding;
	bh=UGZzbHRqAnK/ZyUgdyU0fcYmNutf5cdRz966awtKeFI=;
	b=Lc5WuaW9CPsaxGg+0e+8MBf5uxBLBiXI1HIwWmsjBMjlCrCBuWmABvQCia6BHwmoN/KC
	 ueAdK0L4CQACgd5VtOUtc1nuduAy0Go0K+a693DyWgY1EgKrXUqSNrIiyaDTzvIdLnv71
	 5KrhngGXlGZjoBi6AxJF7LUkRiLoflo227JMMPqsuuvvnfD2zwpm+hLKHpyuGAkRHz9bL
	 yHS3bTK2DS1GKF7Bts7597kwzCTO6NweN413fAsZ394O2IeC55kuHWjY47A1L/pcA6Wix
	 pxvcdE9uSGUEOTDvZFlS6Fs05iXLPDzCL4SXUnPpHQYkRsx4Nt9Di10J8HIEZ8slm6w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=jvT6ijdt;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 39454606A31A;
	Fri, 11 Dec 2026 17:16:46 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=jvT6ijdt
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 2379C1F01563;
	Fri, 11 Dec 2026 17:16:44 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797009406;
	bh=UGZzbHRqAnK/ZyUgdyU0fcYmNutf5cdRz966awtKeFI=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=jvT6ijdtpKbvszOPVX0m9HGXLIQcokssobxiBzF3fDNBZQ9RTGhx6d8qlTNnJv7/l
	 80dBctFj7f6jekWLFEYgWwFWKbaSESaFnm3T347eC2kmMNFQY7oPg0aea9Ou34UakG
	 LMDCbdixSBqvAhE1cvwb9Qm/9wkgj69OTDBIBiG16DTqEewZGU6M5CPS/32nlP5oCh
	 dYBcT7wUy8c34uToVxntoQL/yLiNQDnDOE2N9ikC7nw6QxnUttOA8R5FHQJjJpb/DC
	 oyHr6UCyBG5dXJAGodxwMfKAA0pvxbSYwIOh8c3AeDLZhLc7LcxcxsySbSRMueBshk
	 BnVPGkULaUHOg==
From: Lee Jones <lee@kernel.org>
To: lee@kernel.org,
	Herbert Xu <herbert@gondor.apana.org.au>,
	"David S. Miller" <davem@davemloft.net>,
	Paul Louvel <paul.louvel@bootlin.com>,
	Evgeniy Polyakov <johnpol@2ka.mipt.ru>,
	Kim Phillips <kim.phillips@freescale.com>,
	Christophe Leroy <chleroy@kernel.org>,
	linux-crypto@vger.kernel.org
Cc: linux-kernel@vger.kernel.org,
	stable@vger.kernel.org
Subject: [PATCH 10/12] crypto: talitos - Check dma_map_sg() return values in ipsec_esp()
Date: Fri, 11 Dec 2026 17:14:17 +0000
Message-ID: <20261211171522.144882-11-lee@kernel.org>
X-Mailer: git-send-email 2.56.1.987.g2ec0ab4260-goog
In-Reply-To: <20261211171522.144882-1-lee@kernel.org>
References: <20261211171522.144882-1-lee@kernel.org>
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

ipsec_esp() does not check for zero returns from dma_map_sg() when
mapping either the source or destination scatterlist, and discards the
mapped entry count returned for the destination scatterlist.  If DMA
mapping fails, hardware is programmed with unmapped or zeroed scatterlist
entries and the extended descriptor is leaked or corrupted.

Check both dma_map_sg() calls, capture the mapped destination count, and
unwind any already-mapped DMA buffers and the extended descriptor on
failure before returning -ENOMEM.

Fixes: 549bd8bc5987 ("crypto: talitos - Implement AEAD for SEC1 using HMAC_SNOOP_NO_AFEU")
Closes: https://sashiko.dev/#/bug/linux-7c420ddf-ad6f-4245-9cf2-6ed3994494eb
Cc: stable@vger.kernel.org
Signed-off-by: Lee Jones <lee@kernel.org>
---
 drivers/crypto/talitos.c | 34 +++++++++++++++++++++++++++++-----
 1 file changed, 29 insertions(+), 5 deletions(-)

diff --git a/drivers/crypto/talitos.c b/drivers/crypto/talitos.c
index e68addffc269..443b3da7260b 100644
--- a/drivers/crypto/talitos.c
+++ b/drivers/crypto/talitos.c
@@ -1300,13 +1300,18 @@ static int ipsec_esp(struct talitos_edesc *edesc, struct aead_request *areq,
 	to_talitos_ptr(&desc->ptr[0], ctx->dma_key, ctx->authkeylen, is_sec1);
 
 	sg_count = edesc->src_nents ?: 1;
-	if (is_sec1 && sg_count > 1)
+	if (is_sec1 && sg_count > 1) {
 		sg_copy_to_buffer(areq->src, sg_count, edesc->buf,
 				  areq->assoclen + cryptlen);
-	else
+	} else {
 		sg_count = dma_map_sg(dev, areq->src, sg_count,
 				      (areq->src == areq->dst) ?
 				      DMA_BIDIRECTIONAL : DMA_TO_DEVICE);
+		if (!sg_count) {
+			ret = -ENOMEM;
+			goto err_unmap;
+		}
+	}
 
 	/* hmac data */
 	ret = talitos_sg_map(dev, areq->src, areq->assoclen, edesc,
@@ -1344,9 +1349,15 @@ static int ipsec_esp(struct talitos_edesc *edesc, struct aead_request *areq,
 
 	/* cipher out */
 	if (areq->src != areq->dst) {
-		sg_count = edesc->dst_nents ? : 1;
-		if (!is_sec1 || sg_count == 1)
-			dma_map_sg(dev, areq->dst, sg_count, DMA_FROM_DEVICE);
+		sg_count = edesc->dst_nents ?: 1;
+		if (!is_sec1 || sg_count == 1) {
+			sg_count = dma_map_sg(dev, areq->dst, sg_count,
+					      DMA_FROM_DEVICE);
+			if (!sg_count) {
+				ret = -ENOMEM;
+				goto err_unmap_src;
+			}
+		}
 	}
 
 	if (is_ipsec_esp && encrypt)
@@ -1393,6 +1404,19 @@ static int ipsec_esp(struct talitos_edesc *edesc, struct aead_request *areq,
 		kfree(edesc);
 	}
 	return ret;
+
+err_unmap_src:
+	if (!is_sec1 || (edesc->src_nents ?: 1) == 1)
+		dma_unmap_sg(dev, areq->src, edesc->src_nents ?: 1,
+			     DMA_TO_DEVICE);
+err_unmap:
+	if (ivsize)
+		dma_unmap_single(dev, edesc->iv_dma, ivsize, DMA_TO_DEVICE);
+	if (edesc->dma_len)
+		dma_unmap_single(dev, edesc->dma_link_tbl, edesc->dma_len,
+				 DMA_BIDIRECTIONAL);
+	kfree(edesc);
+	return ret;
 }
 
 /*
-- 
2.56.1.987.g2ec0ab4260-goog

