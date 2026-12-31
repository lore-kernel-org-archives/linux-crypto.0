Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=117.135.210.5
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798710277;
	b=P6c3On41G1YU54UuIQ9zPb5+nhQ+uugXTY0/hTadiK3xwaL2JviVMge02GI/w36LIhGU
	 K/hkEoGsJzqAVEWSBni4wOBUMdeKUfB4Zi0RBsNk1wIctCqutmH7YBjX0GZ+R8aogfbna
	 LFovwgFqhI6JEfVg6KE6tSHVuP3bcbGgDJaVPwJt9bIm/Yf30rdEaRxy2Hju5FyMSW9X8
	 vzZMXNp2ht1PExOseggCrOAz63VLwX0G/uL6L3yUzx3unDwUk/cB7WW1WLEZPORtJdaJ9
	 rdWikxuNY1DenQtX5a9FvQFRkwpH7fdR2LzXula9TEoCoil9D8GmhGPfrefVejWemUw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798710277;
	h=DMARC-Filter:DKIM-Signature:Received:From:To:Cc:Subject:Date:
	 Message-ID:X-Mailer:MIME-Version:Content-Transfer-Encoding:
	 X-CM-TRANSID:X-Coremail-Antispam:X-CM-SenderInfo;
	bh=SxdoJawmDBO6MpwwcT+zKUJTtrP/ZakS/qs0oDoACqk=;
	b=XrmotH4WNXz7pcHFM6u5zamyzpGkVgIIa63jktVXmxtCR6443IcjGelvYzYggLembQbn
	 BvYYcjeNrErZc+mVZbuD0jKcY1oc5mJjON9DIuS2wRHyFY6IiFo47C6N/FTGf5jrVxn9R
	 2ptaFLvQpgS4HUq+vG4Kmk3sbCY+b2YyWsI5EcOcIOaac3ThcswkAiFuCPfzHGXLqNmWv
	 l1M7BJLyqE4wZAxzqleOKQ8z76QVHRje9COClhdSJeXQIt5OVV/7Hbiwn2yl4qfRy5qqj
	 +7XDqxZvtHE0Cdj5QvP7v95OqPeo+QgoRG35aOxNONvOqmwND0zmrhEy5YJj7CbI3vA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=163.com;
	spf=pass smtp.mailfrom=163.com;
	dkim=pass header.d=163.com header.i=@163.com header.a=rsa-sha256 header.s=s110527 header.b="WcIjvm+/";
	arc=none smtp.remote-ip=117.135.210.5
Received: from m16.mail.163.com (m16.mail.163.com [117.135.210.5])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C9CBA606A31F;
	Thu, 31 Dec 2026 09:44:33 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org C9CBA606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=163.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=163.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=163.com header.i=@163.com header.a=rsa-sha256 header.s=s110527 header.b=WcIjvm+/
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=163.com;
	s=s110527; h=From:To:Subject:Date:Message-ID:MIME-Version; bh=Sx
	doJawmDBO6MpwwcT+zKUJTtrP/ZakS/qs0oDoACqk=; b=WcIjvm+/OdxrnTgqeR
	EYxjHONMfxzFMHvekbataiPkAl3WSgvzsdFllMRyfoltz9n941MkVUSO9PdgKNdr
	mqyFV1yEQHSIthWjyYc5fHl2GMfmveZOKtasASQSrGXIFhim7IdU5ZkH4RMLWzHC
	YenMCzQGV+cPa1YIJLVqDUZKg=
Received: from user-VMware-Virtual-Platform.localdomain (unknown [])
	by gzsmtp1 (Coremail) with SMTP id PCgvCgDXH4XsIzZrE83GNQ--.24648S2;
	Thu, 31 Dec 2026 17:44:12 +0800 (CST)
From: Junlin Li <junlin_0118@163.com>
To: Herbert Xu <herbert@gondor.apana.org.au>,
	"David S. Miller" <davem@davemloft.net>
Cc: Dan Williams <djbw@kernel.org>,
	linux-crypto@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	stable@vger.kernel.org
Subject: [PATCH] async_tx: async_memcpy: Unmap buffers before CPU fallback and check errors
Date: Thu, 31 Dec 2026 17:44:11 +0800
Message-ID: <20261231094411.2932640-1-junlin_0118@163.com>
X-Mailer: git-send-email 2.43.0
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
X-CM-TRANSID:PCgvCgDXH4XsIzZrE83GNQ--.24648S2
X-Coremail-Antispam: 1Uf129KBjvJXoWxAFy3CF18JFy8XFW7Ww4rZrb_yoW5Zryfpr
	95Xa90kr4ftr4F9r4xXr4F9r1F9ws5A3y3AFZ7C34fC3s8XryktFW8CFWDtr97Jr17Gry0
	qrWkAa1rCFWkKFJanT9S1TB71UUUUU7qnTZGkaVYY2UrUUUUjbIjqfuFe4nvWSU5nxnvy2
	9KBjDUYxBIdaVFxhVjvjDU0xZFpf9x07jZF4iUUUUU=
X-CM-SenderInfo: xmxqzx1qbqiiqy6rljoofrz/xtbC2wxsAGs2I+xl1gAA3a

In async_memcpy(), dma_map_page() return values are stored in
unmap->addr[0] and unmap->addr[1] without checking dma_mapping_error(),
and unmap->to_cnt / unmap->from_cnt are set unconditionally before the
mappings succeed. If a mapping fails, an invalid DMA address is passed
to device_prep_dma_memcpy() and later to dma_unmap_page().

In addition, when device_prep_dma_memcpy() returns NULL and execution
falls back to CPU memcpy(), dmaengine_unmap_put(unmap) is called only
after memcpy() returns. On non-coherent DMA devices or when bounce
buffers are used, unmapping DMA_FROM_DEVICE after CPU writes can
corrupt the destination page and violates the DMA API.

Set unmap->len before mapping, check dma_mapping_error() for both
source and destination pages before recording their counts and
preparing the DMA descriptor, and release the unmap data before
kmap_atomic() / memcpy() in the synchronous fallback path.

Found by LLM-assisted static analysis.
Compile-tested only on x86_64; not tested on real hardware.

Fixes: 8971646294bd ("async_memcpy: convert to dmaengine_unmap_data")
Cc: stable@vger.kernel.org
Signed-off-by: Junlin Li <junlin_0118@163.com>
---
 crypto/async_tx/async_memcpy.c               |  21 +++++++++++++++------
 1 file changed, 15 insertions(+), 6 deletions(-)

diff --git a/crypto/async_tx/async_memcpy.c b/crypto/async_tx/async_memcpy.c
index c538e30e9909..dbe82d0c8982 100644
--- a/crypto/async_tx/async_memcpy.c
+++ b/crypto/async_tx/async_memcpy.c
@@ -50,31 +50,42 @@ async_memcpy(struct page *dest, struct page *src, unsigned int dest_offset,
 		if (submit->flags & ASYNC_TX_FENCE)
 			dma_prep_flags |= DMA_PREP_FENCE;
 
-		unmap->to_cnt = 1;
+		unmap->len = len;
 		unmap->addr[0] = dma_map_page(device->dev, src, src_offset, len,
 					      DMA_TO_DEVICE);
+		if (dma_mapping_error(device->dev, unmap->addr[0]))
+			goto sync_fallback;
+		unmap->to_cnt = 1;
+
+		unmap->addr[1] = dma_map_page(device->dev, dest, dest_offset,
+					      len, DMA_FROM_DEVICE);
+		if (dma_mapping_error(device->dev, unmap->addr[1]))
+			goto sync_fallback;
 		unmap->from_cnt = 1;
-		unmap->addr[1] = dma_map_page(device->dev, dest, dest_offset, len,
-					      DMA_FROM_DEVICE);
-		unmap->len = len;
 
 		tx = device->device_prep_dma_memcpy(chan, unmap->addr[1],
 						    unmap->addr[0], len,
 						    dma_prep_flags);
 	}
 
+sync_fallback:
+
 	if (tx) {
 		pr_debug("%s: (async) len: %zu\n", __func__, len);
 
 		dma_set_unmap(tx, unmap);
 		async_tx_submit(chan, tx, submit);
+		dmaengine_unmap_put(unmap);
 	} else {
 		void *dest_buf, *src_buf;
+
 		pr_debug("%s: (sync) len: %zu\n", __func__, len);
 
 		/* wait for any prerequisite operations */
 		async_tx_quiesce(&submit->depend_tx);
 
+		dmaengine_unmap_put(unmap);
+
 		dest_buf = kmap_atomic(dest) + dest_offset;
 		src_buf = kmap_atomic(src) + src_offset;
 
@@ -86,8 +97,6 @@ async_memcpy(struct page *dest, struct page *src, unsigned int dest_offset,
 		async_tx_sync_epilog(submit);
 	}
 
-	dmaengine_unmap_put(unmap);
-
 	return tx;
 }
 EXPORT_SYMBOL_GPL(async_memcpy);

base-commit: aebb7274476403040d582c61478df8f4a7bf9cd3
-- 
2.43.0

