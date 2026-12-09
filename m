Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.48
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796834057;
	b=plMHapBTq6ENKBMy2qPuEm8RaTYjlNKnRO/PvC0aDUPN2yGvnshp/5j+iKOG5T7cecJ5
	 yNxp0cz/NaZnKWwbf386h+2IqeD1q06WFdHH4U2ALX7sTJ94bDS2TjOwnsY8m9B9hHvYH
	 N7SCHJVvOenb/qT7/4J8MsdiL9qLkSSi0RNwRnT4TPUAovUEMQwtYIsNBayryn5GpnN7I
	 cYpI0BgTv0nnMjoJIogDLXesA2sty3tUwgyXbdNKKZVuRZEUJ9LUSinHDNmisVW7cikW1
	 XaAHnbsvjHARSWg3eZte4Hii0ysEnMAxx+3NMklvM3n/k1nkVqUGPLh3mRRbmzMpTdg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796834057;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=lv0B0kzWojVShZklQ0ixHTmJqDC8x3jyMFKHbPV10Tw=;
	b=JBHQEn4lVwCchSZZ8BlKaobE+pN3+1ilPaQJfyxnw/igX5Nh2PKwH+daVWqYEWGRgdND
	 SOuR2WCBMXqP02BryHV4nHWSOrosVAwYgbjFds7qE87+1UcLyS29TEnl/ZFgnd0s5KAf5
	 cs2oigw3QsShIIj8sAc2icKD688qkqS8eSDBI4sI/yUqBp54eRXL+Rg7ioaF3HLJBgfhy
	 Kznav7VlNUlaNDe6oSLiWzJUpB7usjV1wg9AQbJRaa9CWN8u7I7KEpcUka0nlsgO4EP3C
	 +kmLTb6d0oo1oKvVAHTsUEgOEmvYkHTJTAKYxhfTlT4ifiAdBNrZAyH5/1AKhRAapjQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=baylibre.com;
	spf=pass smtp.mailfrom=baylibre.com;
	dkim=pass header.d=baylibre.com header.i=@baylibre.com header.a=rsa-sha256 header.s=google header.b=CrPCClo5;
	arc=none smtp.remote-ip=209.85.221.48
Received: from mail-wr1-f48.google.com (mail-wr1-f48.google.com [209.85.221.48])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B2AF1606A32F
	for <linux-crypto@vger.kernel.org>; Wed,  9 Dec 2026 16:34:16 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org B2AF1606A32F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=baylibre.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=baylibre.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=baylibre.com header.i=@baylibre.com header.a=rsa-sha256 header.s=google header.b=CrPCClo5
Received: by mail-wr1-f48.google.com with SMTP id ffacd0b85a97d-48dee593f18so979311f8f.3
        for <linux-crypto@vger.kernel.org>; Wed, 09 Dec 2026 08:34:16 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=baylibre.com; s=google; t=1796834055; x=1797438855; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=lv0B0kzWojVShZklQ0ixHTmJqDC8x3jyMFKHbPV10Tw=;
        b=CrPCClo55ODSVJTw7mdrj8yYpmk6v3HUNUyQZMLp+5Nrun2kxlpDJ15pf8kJaL3kBr
         jDfl5PBwmFqOQz2VaghII22zyaJq8Cdm5B+93RDPT9QheOm7VDgyNT2zfziltNpE2y6k
         AP3WTqrK13Ans35AEHQJqgqu5847ndq83Dw+fQWGbFcu8bRrlZ3A0qNKM2GRaltjhb+r
         QIU8Yeq7WOrWFPGaNOZJcQ2TmebEpHadNhe8sV3zGo6JgJBVfKxS4oWEjMCiId++SOmP
         JVDvZH/lPJ2XrKgPBx2aoNVkbzNJ4kEA3f5AA1lZf08tJ6Z52rre7UqUc9oiRgjwD3f4
         /F9g==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796834055; x=1797438855;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=lv0B0kzWojVShZklQ0ixHTmJqDC8x3jyMFKHbPV10Tw=;
        b=iKBE5mcLDFs9XP9dK5+wSBir8zOMsss1otmfvELEF9Dt9MhQbSDeXZXmgW/EH7+q/v
         gyI62e1ZNRxYDVtS1AMAxhxUPXSxwo2luaiCbEW+mANxRHsIr8uAPhgaq+gh6uH16KSG
         oQEJAf1kKsS8V3WygQM7QzJz5FapfIf1A+E/N0/pGakbwQPkCaxOdxyCvVxRPDStEy01
         ZXpjBikH6tijzI2Zz0JxtcU9m+pWzr29KRdW3+Bh0LH4E1ZyLJvmf4sM+yNaEMa2qV//
         zmyKYQwwEh82+MhJ/hfnSqxkMEUcIvr8dQWuogv7gxjAteaYXvqyrSNs6HBnOufoKmch
         E8eg==
X-Forwarded-Encrypted: i=1; AL+hErEQvi7Q3d86Y/UOhi/B/HZ+nlpTbTry+76eU76crV9dLNfXOM10mYIGw07sRH+YVVrmjQ8fMcbLU78/4Ro=@vger.kernel.org
X-Gm-Message-State: APuU4Z/IohPPUReHZbr2rvOB+NgJS+foevVQR+WLSREJv10irndvr3eh
	7Z6UHiqDmsJGzRcKxDMa0dqAQ0WJYJx3MBYJL+FHoQwLi5+IQ+tFEi0G1nHsiZ77LjE=
X-Gm-Gg: AZFdTZctv+9RDEdfMTm3unvv+9y9kW+OjAHdOH1tyeoKXM+vkcdNZV1KWaQLgX3pJgJ
	pxhVGkIumLFAqvq+giitp8B6+NITZUnk5Cn+PDOFZ5McpwGUf4ZLZ+q14wf3GGPVseAm8MNB5M+
	YyEsasQTyPBWufkPZ3o/Ns99GTyVXlnMviqE6QJO3maaO7rkxiFKYQrRhMyo692MwbShYxF2fFo
	89r05SE40oFNqKUl2thLdNGgg2w+zkLC6sHjQQJY9M8NSuSE9WvNDUnAC3NCsekWduWapqygUFs
	qkoGRNPtINnNVDWN6dhER+awBCBvzfb0VSBAtlIeSfWzTT8+ZuiUrqWRdtNEGxM6xrPHSlXRF2w
	Rs/XYw1qSRthFS2/SHtgz/w3Jlkhx9Y6jBLGvIK0C1+PmWyGJ6/DDf2a1aoio5LwFrYhSkYlDR2
	CoL/8wW7G/2ZQDORneCa5JM4MihXtUaPWs+ksyC4nJsGn1KU3w7d4EjqMaFL7K64TajsFmnGatv
	6Xi9cLO/TPCkzC3QySHxWa0EHMn8KOrePcO90p9pXXHCzncqJ21wAfAfzMZYcZQYDp72u4mNKFb
	q8VP9OYaaId7wq1RZErCBZDkuQFLz3xtDlRnXVX/oP3kY88=
X-Received: by 2002:a05:600c:4e55:b0:4b8:4af2:88b3 with SMTP id 5b1f17b1804b1-4bc0ed3d200mr64819195e9.22.1796834054876;
        Wed, 09 Dec 2026 08:34:14 -0800 (PST)
Received: from localhost.localdomain ([2a01:e0a:1264:e140:4d18:9bd3:e16:ab6f])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4e029c80c54sm7866027f8f.46.2026.12.09.08.34.14
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 09 Dec 2026 08:34:14 -0800 (PST)
From: Jean-Michel Hautbois <jmhautbois@baylibre.com>
To: Gonglei <arei.gonglei@huawei.com>,
	Herbert Xu <herbert@gondor.apana.org.au>,
	"Michael S. Tsirkin" <mst@redhat.com>,
	Jason Wang <jasowangio@gmail.com>
Cc: Xuan Zhuo <xuanzhuo@linux.alibaba.com>,
	=?UTF-8?q?Eugenio=20P=C3=A9rez?= <eperezma@redhat.com>,
	"David S. Miller" <davem@davemloft.net>,
	lei he <helei.sig11@bytedance.com>,
	zhenwei pi <pizhenwei@bytedance.com>,
	virtualization@lists.linux.dev,
	linux-crypto@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	Jean-Michel Hautbois <jmhautbois@baylibre.com>,
	stable@vger.kernel.org
Subject: [PATCH] crypto: virtio - restore the IV of a request the virtqueue refused
Date: Wed,  9 Dec 2026 17:34:00 +0100
Message-ID: <20261209163359.601162-2-jmhautbois@baylibre.com>
X-Mailer: git-send-email 2.47.3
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

__virtio_crypto_skcipher_do_req() replaces req->iv with the output IV of
a decryption, its last ciphertext block, before queueing the request.
When the virtqueue is full, crypto_engine retries the request (-ENOSPC),
and the retry decrypts the first block with that wrong IV.

Restore the input IV when the request is not queued. Updating req->iv
only once queued would race with the device on an in-place request.

With a virtio-crypto device throttled by QEMU, 4432 to 6522 of 8192
concurrent cbc(aes) decryptions came out wrong, none with this patch.

Fixes: 4e0d352af04c ("virtio-crypto: enable retry for virtio-crypto-dev")
Cc: stable@vger.kernel.org
Signed-off-by: Jean-Michel Hautbois <jmhautbois@baylibre.com>
---
 drivers/crypto/virtio/virtio_crypto_skcipher_algs.c | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/drivers/crypto/virtio/virtio_crypto_skcipher_algs.c b/drivers/crypto/virtio/virtio_crypto_skcipher_algs.c
index 3ca441ae2759..53995b400834 100644
--- a/drivers/crypto/virtio/virtio_crypto_skcipher_algs.c
+++ b/drivers/crypto/virtio/virtio_crypto_skcipher_algs.c
@@ -455,6 +455,8 @@ __virtio_crypto_skcipher_do_req(struct virtio_crypto_sym_request *vc_sym_req,
 	return 0;
 
 free_iv:
+	/* Not queued: undo the req->iv update above, the engine may retry */
+	memcpy(req->iv, iv, ivsize);
 	kfree_sensitive(iv);
 free:
 	kfree_sensitive(req_data);

base-commit: e1ec0b1e859b0f2261d64b3db95991c2da627af4
-- 
2.47.3

