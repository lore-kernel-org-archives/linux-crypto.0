Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797009392;
	b=eNkJTzedbImya/LTx+LXLITOtvyndrrRtaWZEOqA8xdYOOF6Iynl6xTTN6YQ77aMHC5R
	 ZD9fvwGVJ1vXbwQhzx998m+qQ+yn4S6D/Db6koh2kVleHQY4pZUx8BBoTgGHt2W8dzvW+
	 dkyiuO9229JXHBCavE67Vu/xk1mzhu1OPyDeAYcLGZqpvVpl9w+yI7HI19bMER1JqIW6S
	 vx3qS7BVE4vdofnSVwzNAvUI7JE1ZuCdX3iL4ljnzo+lY/MrjsoQOSKvRUxZu1tfIG6Qp
	 D4zfZhCccOhcPjdj7jRSFLcsY4mDEYUMlT9oepohrr/2zX933+t4xN2r59lekEXVeOw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797009392;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Transfer-Encoding;
	bh=p8ykL+3Ur+MiYgoIr3P6jIKeTH/4kaqUx7kPa6e1Nvw=;
	b=CVyE3cTCIGPXIVsTSSHDW9Yyh3UVwxfsNLrsYxs47yYbMtgiN/CwK2Chiq2oSu/Z3H72
	 RLbBwMOt7uU8fW7rG/eclqz0hSBupxiDAtDqid+vwixqe5s4GGLdAMqq01xRG7UKikPiP
	 GdnAeH8LEosLobXKrMrkI+DcWqdsU5hChqQseZzBs+LABUBiwLhsVi60nzdqvehYb7jMl
	 5nwVCrEZsefWuiOa2FlSLhH7iX3SzYqM3rdneKjxsxjM0CCGfjzHtAiF/RbqOEQUdJzz1
	 Qecje0wcfR8z9A68PugVLQW4SM8CenhMc/pTodsjws8ATc4/4L6zbtdJ31zM1Y4A/bw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=hYmp4WMM;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 35237606A31A;
	Fri, 11 Dec 2026 17:16:31 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=hYmp4WMM
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 500151F01562;
	Fri, 11 Dec 2026 17:16:30 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797009391;
	bh=p8ykL+3Ur+MiYgoIr3P6jIKeTH/4kaqUx7kPa6e1Nvw=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=hYmp4WMMSF8zsLpUV/w0hhbkeQqJDTfK6g0mFIcQPSGcqnDfjY40SfhF4ynkOjSel
	 OQWcGkB0ES0HDcwCi6oZlDBOia8z1K/EYOPN8yi8DE5/NgzNzbszemm1iwOqgWo+9G
	 KdPnWL0f20epXcrS6nk+GQrBoOf2LLpR7Fx9AZ4/ET6e0sCQvr/U7dyqrFgRVBGZpK
	 QFpla72RAgRxhnMMYeaotL9ZO+d7RLrWHhVingmIsrz/QHqgGVSz3E2TXUUL5oWF2n
	 amoRXZclmc5wT6R+pVKyocfpK38eyJofw5A1/rnU3igbK8mIv8e8osAeA2yRxr0LmV
	 ODE1w07CZo84w==
From: Lee Jones <lee@kernel.org>
To: lee@kernel.org,
	Herbert Xu <herbert@gondor.apana.org.au>,
	"David S. Miller" <davem@davemloft.net>,
	Paul Louvel <paul.louvel@bootlin.com>,
	Evgeniy Polyakov <johnpol@2ka.mipt.ru>,
	Kim Phillips <kim.phillips@freescale.com>,
	linux-crypto@vger.kernel.org
Cc: linux-kernel@vger.kernel.org,
	stable@vger.kernel.org
Subject: [PATCH 08/12] crypto: talitos - Check dma_mapping_error() in talitos_edesc_alloc()
Date: Fri, 11 Dec 2026 17:14:15 +0000
Message-ID: <20261211171522.144882-9-lee@kernel.org>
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

talitos_edesc_alloc() maps iv_dma and edesc->dma_link_tbl with
dma_map_single() without checking dma_mapping_error().  A DMA mapping
failure passes DMA_MAPPING_ERROR to hardware descriptors and subsequent
unmap calls.

Check dma_mapping_error() for both mappings, unwinding iv_dma and
freeing edesc before returning ERR_PTR(-ENOMEM) on failure.

Fixes: 9c4a79653b35 ("crypto: talitos - Freescale integrated security engine (SEC) driver")
Closes: https://sashiko.dev/#/bug/linux-abd97bd7-9704-45b4-bb88-6d7eeb1d7da5
Cc: stable@vger.kernel.org
Signed-off-by: Lee Jones <lee@kernel.org>
---
 drivers/crypto/talitos.c | 14 +++++++++++++-
 1 file changed, 13 insertions(+), 1 deletion(-)

diff --git a/drivers/crypto/talitos.c b/drivers/crypto/talitos.c
index 570cee5ffbc0..8623628f8f0a 100644
--- a/drivers/crypto/talitos.c
+++ b/drivers/crypto/talitos.c
@@ -1468,6 +1468,10 @@ static struct talitos_edesc *talitos_edesc_alloc(struct device *dev,
 	if (ivsize) {
 		iv = memcpy(((u8 *)edesc) + alloc_len - ivsize, iv, ivsize);
 		iv_dma = dma_map_single(dev, iv, ivsize, DMA_TO_DEVICE);
+		if (dma_mapping_error(dev, iv_dma)) {
+			kfree(edesc);
+			return ERR_PTR(-ENOMEM);
+		}
 	}
 	memset(&edesc->desc, 0, sizeof(edesc->desc));
 
@@ -1476,10 +1480,18 @@ static struct talitos_edesc *talitos_edesc_alloc(struct device *dev,
 	edesc->iv_dma = iv_dma;
 	edesc->dma_len = dma_len;
 	edesc->next_desc = NULL;
-	if (dma_len)
+	if (dma_len) {
 		edesc->dma_link_tbl = dma_map_single(dev, &edesc->link_tbl[0],
 						     edesc->dma_len,
 						     DMA_BIDIRECTIONAL);
+		if (dma_mapping_error(dev, edesc->dma_link_tbl)) {
+			if (ivsize)
+				dma_unmap_single(dev, iv_dma, ivsize,
+						 DMA_TO_DEVICE);
+			kfree(edesc);
+			return ERR_PTR(-ENOMEM);
+		}
+	}
 
 	return edesc;
 }
-- 
2.56.1.987.g2ec0ab4260-goog

