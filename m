Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797009422;
	b=lQB5IMj4WKMx6PmGITOcqb4F279ek3TPE4DlxuEEQc7rGPJFsxq7bm+I7DemcryVA4u9
	 wM2gu8C31fIEAyvqwff+AXv/HKbWsHhYTPFeiMRBppu39/lOn6WxSH3RNQQHkq95mDQJ4
	 Lwom+3fbVvmqeafqwIA5sixREq6Ai/n3tn28vNTkwRaeAsCjMup6RzcLw/7wye1njZlYa
	 6AKmhk4VckpP2kyeaz3NDKIOysCRMyq0ZSVOWCNmaWGAASVE0nRhXXq4s0ZvSMDTmdCPG
	 xAemF/u/fPUex25MCHLYfbd1nNgcxzg66FTUkvii/gvyh+ag4FtFjeWPmwPLYqg1FRw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797009422;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Transfer-Encoding;
	bh=uErgK87eTq5w0DcLqvw9hkFmgWbgfwKTdF3c84arI0Y=;
	b=GM0BTaGRGsVQqTmNWcET7830FlFzqWjX06DuDQ4FzGiHn16VdPx2tVm6N/sH0Bfn9JRZ
	 3bh7hg6D+jWjtXNrbMVxe+iQSUXa8RB6DdYWjNvlRoTb/CFOTdlzhHMgdnM6FCEVmJJY+
	 IHUN3ijGheWZbvO7Fm7X1Z57uGil+EcI1RCcjfDs5zgb8vz5nB1ucUT79iFauHJiedd/8
	 1fjPxENXCUWg7DN0us2i/GnJNVzqBbvzwpl2VX5ryq6yzUA6oeZ3IYiZPiFt1NleGsDSY
	 q85RNAWQDt5N/vcrmayf6qqrnMwBfe+iaoZfFka5lItXYbYD1lBs7cD5lAL2JnHKrBw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Wh3hKuYU;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4B896606A32F;
	Fri, 11 Dec 2026 17:17:02 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Wh3hKuYU
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 333181F01563;
	Fri, 11 Dec 2026 17:17:00 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797009421;
	bh=uErgK87eTq5w0DcLqvw9hkFmgWbgfwKTdF3c84arI0Y=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=Wh3hKuYUPUVmE2WgsV41OYZkrblHr/vkLjW/kE0sgKdHSyjrrkgl32SSlHkaFq8ou
	 f1VgPag171i28dJi3SQHThpLH1bEbA1HBkji2kGHGBdui8wddlVbLyMJm87cQUnj+2
	 F4Cxu7i55iZPjWyy0F6TXVwywZqvICedAIsPy/xIaO30KrtU4tRJcJ86BDbbJ6m0cK
	 nM79XKkjfYUIJQMvYEAKWjtYVL53JsDpq1XjtWSrYojtG4qXPYUhQWJoGZmRKxovc0
	 r4kDJMHGk68qaF3DRCIRER0LI0tM1NwQOMnWVlWz5sJepz48YOrqSFhqMdORx5SGVW
	 8Hq0jQrPX1vYw==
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
Subject: [PATCH 12/12] crypto: talitos - Sync SEC1 bounce buffer for CPU before reading
Date: Fri, 11 Dec 2026 17:14:19 +0000
Message-ID: <20261211171522.144882-13-lee@kernel.org>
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

talitos_sg_unmap() calls dma_sync_single_for_device() immediately before
copying hardware output out of the SEC1 bounce buffer with
sg_pcopy_from_buffer().  Transferring ownership to the device instead of
the CPU violates the DMA API and risks reading stale cache lines on
non-coherent architectures.

Use dma_sync_single_for_cpu() so the CPU observes the data written by the
device before copying it into the destination scatterlist.

Fixes: 6f65f6ac5fb3 ("crypto: talitos - implement scatter/gather copy for SEC1")
Closes: https://sashiko.dev/#/bug/linux-e56875a1-6a7c-4d39-9ccc-c490895ce04a
Cc: stable@vger.kernel.org
Signed-off-by: Lee Jones <lee@kernel.org>
---
 drivers/crypto/talitos.c | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/drivers/crypto/talitos.c b/drivers/crypto/talitos.c
index ac5bdbebd391..7f5c4b3fb50c 100644
--- a/drivers/crypto/talitos.c
+++ b/drivers/crypto/talitos.c
@@ -1054,8 +1054,8 @@ static void talitos_sg_unmap(struct device *dev,
 	unsigned int dst_nents = edesc->dst_nents ? : 1;
 
 	if (is_sec1 && dst && dst_nents > 1) {
-		dma_sync_single_for_device(dev, edesc->dma_link_tbl + offset,
-					   len, DMA_FROM_DEVICE);
+		dma_sync_single_for_cpu(dev, edesc->dma_link_tbl + offset,
+					len, DMA_FROM_DEVICE);
 		sg_pcopy_from_buffer(dst, dst_nents, edesc->buf + offset, len,
 				     offset);
 	}
-- 
2.56.1.987.g2ec0ab4260-goog

