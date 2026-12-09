Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.50
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796826908;
	b=UKaKDkLBim4T0X9SBKlBjeii3MlCyuXTeXedPpu8qt1lhjOPhqMf//2F8VbPzol8AD8t
	 IwuLJY2Vqqt/m/lsxI+UBvHwa+ZiiJjB8kWQw12Ovo37ggfmDERi1uymTwHSSyB1vFtDv
	 pao1s3KjJZea76ORTvnawjMVRrLFbejBTBvnhkYAg8WpAOZ+6/7SSquL4/VWt0lGSof4M
	 gmdZYmzcddXLt5gPa5h4WQi1IshKikxfB3xg7TfXnW3BaM18aQ4iXDowEMCFJJZjnxaKh
	 P0WHJHiPshM/6UZh+p1AmR6PLGpfgiANnHXjRmOGSBuQ8hvNthzksCiq8RUFEh4uLLg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796826908;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=EMZtdryxOyTFUpHlFXk7YsJ+RsXaTXVTZ+yF7ypxdAk=;
	b=btuHzXnP+dLLeQs+5bBjCcFwn/fKualUcVBbiSlDOPRTC0FJ7DDXL4vr17OF+lRKNHe9
	 uH5MFHIB/Ufws7J0ELAvDtAWc9CTfZ6Jb9BE5nT0L5GcY206Up5gFNeL+e+y82seuyiJf
	 nxRUd5SSo2Gd1NtN/j3nd5HsY6mg7aIltF2/z/ZnhcGDw0m5pB0V75MUo9FbLk1RqpQ1f
	 kCuvvLRFofTkN1GZ7TUN2/rv+meT06NmTQVnCRhReBlDHxNzDrkKMmQXgsPoBHzyODyD1
	 yMzvum3EdpAmGFmVY7MXHArDUjRQMHQoVjG21egUWI1qRMtucoRT1ya5HO12UnG/dZQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=cU9dDsKk;
	arc=none smtp.remote-ip=209.85.128.50
Received: from mail-wm1-f50.google.com (mail-wm1-f50.google.com [209.85.128.50])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0B020606A31D
	for <linux-crypto@vger.kernel.org>; Wed,  9 Dec 2026 14:35:07 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 0B020606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=cU9dDsKk
Received: by mail-wm1-f50.google.com with SMTP id 5b1f17b1804b1-4bb6756bb1cso1065885e9.2
        for <linux-crypto@vger.kernel.org>; Wed, 09 Dec 2026 06:35:07 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796826906; x=1797431706; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=EMZtdryxOyTFUpHlFXk7YsJ+RsXaTXVTZ+yF7ypxdAk=;
        b=cU9dDsKkcJK0VNjE4OJTRc0UWJZLY3SJXdw3vDMXvmoAs36dWFn1eAk5l3nRfXAzGA
         klX89/ALUiRTid2qKTMxildbq0mKMhxJLL1Deo9UazdPYWKShcV5D5KZytC1XHJ7GSC/
         U/Yj+CSIBiwC5VsbEX16O45PZY+sePqHxK5ePxVJRqquNY0zbnfXt7IecoCQqvS8bqIw
         DWElVbmFJjT5ZGkSBGs5ZH3+/m5UehbZTJRRruQWQ4s+XmUslLvWoFqv6tIJ4k742Drw
         4ird4nbYQSMgS+O45byeCq2P+G24srigtdtsF0349mOflNjNKDGu28Zy7DIyssRxOI+v
         aMpQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796826906; x=1797431706;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=EMZtdryxOyTFUpHlFXk7YsJ+RsXaTXVTZ+yF7ypxdAk=;
        b=RLwsJItj6g0vgwgWeWghTzkl5ZZOWIO9Ozix0Aw8CwD+MeNOSQOeD9/fzpN3rD1Ug3
         X90lK1WPniYC+u6VPAZLfUAub14+vKuypMyozG8hZJbXw5TNTZ0GnH39FVvojZyva8S+
         8KmhHrZOgkD2VjrMS4Gn64T828cxWwwumDd41NX3vwPxHQIVrL3eOOQOoHOrNiCBm+C3
         0YcPXPiBbI/3qsVRm9IL3jN0L6pTqGN/jjK8YyFFtIQ8ftdZP754YFVyMg5ZR5zZ70F4
         xNKGmZZiX4zM8lMWZ9knzQToe+UT74wUEG8T5ZqMXYeXO7n361XTDsjWGQb2hchoqRBe
         lBZA==
X-Forwarded-Encrypted: i=1; AL+hErFwwmGdoPNn9fkmpXuo5Imsjk3sZYJGSK3iK4iAYFKI6qkajeVLg/Voi5yobjk508LGUXeeitgOrATcrjM=@vger.kernel.org
X-Gm-Message-State: APuU4Z8qjETej8x2yKbeAURY55KjF4UvrCOmXpXglnwIHUuHMOdDwvfh
	zO4nyEVWapWXVTEcqGZLvKmpxzgItLdQjqDGEYQ7zOyb7o4aEXD5M/MI
X-Gm-Gg: AZFdTZedda/CoivQ6fhOS53KVlDS0AfhOoYbjGHmH2EDl7XeEb+jf0P+5HQ13nh7vnG
	RozdBF24BKE6t6VWc17zcYl5C+rx8cBY0kVqcHDkiftsyLprMLAI1OW+z/9tehU1PjM08DsvFVw
	V2+JYqrrClafyuq17IYpdpQKAroSR6D90fPWgJzpsAQCs7TA2fMZze4hnHiZl+XFfZ1NCNYIiCx
	jIhU/lHjsgaJhHD/ZNMSCx2tkjrAfzWqJhJ+WKZH3yixP2zdN0dG8WtWA5fo8cJaYXonArjMsx+
	YCw9SrVplTKHwgD2EigPRxb4ifhlN1D2m3ajv5gofIYLyNFFLMAZhDbUF5uItETHe05OgX7Y+D7
	44qM1BlLkMIdJbObstd60TF6Z8ARW+x87RZHElDZ20x17z2uO/2qGq2dkmeGxPKbPce7nh39EQN
	31XbcbUpx0CtAdUciI6onxj2gR9sUpY6PU9z3SEAL08HBOYmptkXeSaWY7065IpdiYn1w7bCryL
	T5bTq6pBAuIAsviXwGS/jhLMj5gbdOnfVMZdW1KvAKdTcA3wyhHrD9jyQrOFW4WxJ51FAd7q5m6
	2w9l2CAajhiVcQeDsU7sPbf/HltcyGEpmhSqXTt2bKPNWdEExRvaqx67fk6jIXbAIDIaszxNYWu
	xaA/d1HHL2gmS3I/GpAg=
X-Received: by 2002:a05:600c:870b:b0:4bb:6c01:de9c with SMTP id 5b1f17b1804b1-4bc11eec37dmr25411175e9.2.1796826906255;
        Wed, 09 Dec 2026 06:35:06 -0800 (PST)
Received: from thomas-precision3591.paris.inria.fr (wifi-pro-83-006.paris.inria.fr. [128.93.83.6])
        by smtp.googlemail.com with ESMTPSA id 5b1f17b1804b1-4bc11d903f1sm40355525e9.4.2026.12.09.06.35.05
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 09 Dec 2026 06:35:05 -0800 (PST)
From: Thomas Fourier <fourier.thomas@gmail.com>
To: 
Cc: Thomas Fourier <fourier.thomas@gmail.com>,
	Srujana Challa <schalla@marvell.com>,
	Bharat Bhushan <bbhushan2@marvell.com>,
	Herbert Xu <herbert@gondor.apana.org.au>,
	"David S. Miller" <davem@davemloft.net>,
	linux-crypto@vger.kernel.org (open list:MARVELL CRYPTO DRIVER)
Subject: [PATCH] crypto: octeontx2 - initialize the hw context before mapping it
Date: Wed,  9 Dec 2026 15:34:43 +0100
Message-ID: <20261209143451.92131-1-fourier.thomas@gmail.com>
X-Mailer: git-send-email 2.53.0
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

cn10k_cpt_hw_ctx_init() maps the freshly allocated hardware context with
dma_map_single() and only then initializes its first word with
cn10k_cpt_hw_ctx_set(). The CPU write happens while the buffer is owned
by the device and no dma_sync_single_for_device() follows, so the device
may read the uninitialized context.

Initialize the context before mapping it.

Fixes: e92971117c2c ("crypto: octeontx2 - add ctx_val workaround")
Signed-off-by: Thomas Fourier <fourier.thomas@gmail.com>
---
 drivers/crypto/marvell/octeontx2/cn10k_cpt.c | 4 +++-
 1 file changed, 3 insertions(+), 1 deletion(-)

diff --git a/drivers/crypto/marvell/octeontx2/cn10k_cpt.c b/drivers/crypto/marvell/octeontx2/cn10k_cpt.c
index d4aab9e20f2a..88c1c40d37cd 100644
--- a/drivers/crypto/marvell/octeontx2/cn10k_cpt.c
+++ b/drivers/crypto/marvell/octeontx2/cn10k_cpt.c
@@ -179,6 +179,9 @@ int cn10k_cpt_hw_ctx_init(struct pci_dev *pdev,
 	hctx = kmalloc(CN10K_CPT_HW_CTX_SIZE, GFP_KERNEL);
 	if (unlikely(!hctx))
 		return -ENOMEM;
+
+	cn10k_cpt_hw_ctx_set(hctx, 1);
+
 	cptr_dma = dma_map_single(&pdev->dev, hctx, CN10K_CPT_HW_CTX_SIZE,
 				  DMA_BIDIRECTIONAL);
 	if (dma_mapping_error(&pdev->dev, cptr_dma)) {
@@ -186,7 +189,6 @@ int cn10k_cpt_hw_ctx_init(struct pci_dev *pdev,
 		return -ENOMEM;
 	}
 
-	cn10k_cpt_hw_ctx_set(hctx, 1);
 	er_ctx->hw_ctx = hctx;
 	er_ctx->cptr_dma = cptr_dma | BIT_ULL(60);
 
-- 
2.53.0

