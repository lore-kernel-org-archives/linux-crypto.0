Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.161.54
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797868316;
	b=dmWh8C/knUocBvU/8hg2fojwCnZCU5ZLXGdl9LrRjtjO0WGY2fnjANVw+QANNBOPBbFd
	 qLqzlI1pCgg/ogIa2h9/vHOBi0HZEyTISrPs1+GamYtPpGmZe+YVotLD/efNmhJS5/vVO
	 TBubTY/7x1+Gxu7W4F7QWK7nyDv3Li/JrI2sYcgUYUFBPGMvZgkz7ScmMHN8bcjSj/kd0
	 +nfvY1FejUbA9a58NEdBWdlU7BO2EYcn6g7E/Y4mhNdEP0Uw8jaeUgA9s5P5t/FprSnEn
	 +T4UMAw91/8qmeiYWoVM0zPbcyNdTT2jIK4eB5wAzAMsRqgAolvYXQz48kUSCVck7PA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797868316;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=PcOnmUvX8QxJvAuqiap9TAMo3Momo09sFpWaBdjQ9Pw=;
	b=LEZb6Gnf2VCtvMhGxBGune66RpWMIQDSvYvq8lqSYOfHfqZ2ZbNrXsCMGZd5ANv/7zLF
	 a4px3FhemzJPSHlqiSCXQq/6OvEKWPzqkX0xRE0RUKXkYKwxC38ci+jZod/SVunLaiUEV
	 HVvt0u/MROrELBBNrhuDHBhbOL2qKhstzrB77IuKFl067SsO9KD7TbIDEo9yfflceFxYf
	 Dtxw7jl2nCgrRP04miJRkv7BIf3aId0nqVtJoxM9F21spDGz+QF6K7EwH1WrUvTUoU6l+
	 Ld7fTNookFPzMFjWD5gRsy5t2KiOkY3deYe1vhAtiX+dacAkyRt6hd2VQ5vNhl7/zUw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=pDjLPmxa;
	arc=none smtp.remote-ip=209.85.161.54
Received: from mail-oo1-f54.google.com (mail-oo1-f54.google.com [209.85.161.54])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id F2040606A33E
	for <linux-crypto@vger.kernel.org>; Mon, 21 Dec 2026 15:51:55 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org F2040606A33E
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=pDjLPmxa
Received: by mail-oo1-f54.google.com with SMTP id 006d021491bc7-71ad5f20016so2954615eaf.1
        for <linux-crypto@vger.kernel.org>; Mon, 21 Dec 2026 07:51:55 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797868315; x=1798473115; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=PcOnmUvX8QxJvAuqiap9TAMo3Momo09sFpWaBdjQ9Pw=;
        b=pDjLPmxaXxGj60vQ+1VY3fiaLYg/RNKJRarsVTfvGrfAL7bukM1boQRFdnl9qmwNK4
         L1sq41Pl9B5dX2hMkxhZ0iUrzQFKHpKmRIdNs7T0nnObJl9WMZol34rgGM3mmeOmGzPC
         fUeI5/5otmV6hSXevAJ97DJsIKqI7TDjErxgkb2juI1ePle71fXtLWuJuBCKX1Hauk4j
         3PoMFYcUUlS2dn6iX+O+V21XNHXE/EARL2N/skMjN1fqb5w+NmXYtyasv5MlIU42rE28
         4rtGIF1B24XlZ+N1gescVUKHyvnyQXmycSIJ7fxmFMEQa22ncQ1uISOYDHdFxdW8pGQT
         urAw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797868315; x=1798473115;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=PcOnmUvX8QxJvAuqiap9TAMo3Momo09sFpWaBdjQ9Pw=;
        b=FjopOHLq4UBrJj6sH+jsFxI+tHnvEKmXjlqdHCmCleCApkkAXvLfoBiH+GsXKp53jS
         4HSdYhQDulshaNKc3/64qROBt/68E37ByoUaY9XL+SHYy1OnfS4d1jQyOs3g6bg0Mr5z
         GQWNiT6hUG5erFFGgKr71yM7t10lZ8H4u4wgGUDJQaQge94Tabjcoc/4tCbCymjZUEmc
         Mw+gro7jlcvL5riX4zCvJXFNb45oHb2COTkHHWPM9pt7OHb4PJ5a4sD//lSGftWST4ha
         7hL7CVEQ+beFzrqQCamESwpbr+cMRvcuDYZ+tadzzv1vaWMkvL3gRDUpGXOvyC7oKapN
         8gjA==
X-Forwarded-Encrypted: i=1; AL+hErHUrW19pzcvF4mtnf7V34QxIm3wsP5w5/8gjwTFEl2jb7nu60urqipqnpp/S/65h8EuYsMaI7Y/+xuTMPA=@vger.kernel.org
X-Gm-Message-State: AB4q+uF3mE+5299/a16hM28EDQBZVOSY6J0klcLbxv3hyACIlV5Q3sBA
	o4+f3jefF7zy0BYLnUBnC8ZbjvKqd729tYNkJxoy9YWSJC//8YYy5d/OaupFzQ==
X-Gm-Gg: AZFdTZfFReHUDzM8GcpCM2HIaSIh/y1l1n/owFiWZOuM1/23hOXkd6TH4/CWTbE17J4
	piFeTAzMrqkdiu222kTfsuO27CPsiWx9FwH86mufg24lmVO4GEKY7adMJISadnyyqzKwTJSHtoL
	HMW00UaQj+C8tEC0nnXHM5ofj4L4nfGnjrHPt9rnx5thMzo0auDfM0CZkHkbONEs1cz1GwbZQYX
	3adHyPY78Y0HsZtZhcC8TCTlf1dHGjWiDWDC/d7ynavzkBOpXC2qSNzQMjHEVvVS2ljzqhLriIm
	twcS13l0QZeul9lErjPkKa6YEcXHzpuHi6OhgGTfDFZ4W33OIE6l7fcUOJcv1SpXIplk5sMtVMa
	Q+WXu+s/GQG4eDaeeS+lmWmXvBUdf6HXI6H3tLyXprjKtXz2cS2SxVb04wD0y90AhTbEltO/tDu
	CoJX7vr31+eMRRxqLR3w7wWWOTvep4E9MCMWvPALdbiZF5FKDWGrlxOIicYhqxD7bqWOV7OuQ4m
	WLRUlq9yqT1sTmsdXQzvYChS7dpE0BKZjKYdHqHl1WAKulnif7hESjIDzKHPLbZGmE/JUw469V6
	U9hYNihtzY3e9UnnEVkQR6XoqmWzIUxv4Odbn0mYXKD6fzp2u5zlutMyFIeR+jh6SIoYQ4fF5K3
	4FlYmWvqHLZag243I+N3rMqNwtZbniYzRL//GFedvolAI1jz1YGgU7izPnLfg6LcbV4852qBlJL
	1tPmC1eMOgMHJ1
X-Received: by 2002:a05:6820:209:b0:72f:5928:e2f5 with SMTP id 006d021491bc7-72f59291bffmr5168410eaf.11.1797868315019;
        Mon, 21 Dec 2026 07:51:55 -0800 (PST)
Received: from tempest-testimage-cc-centos9-stream-server-1191361818 (chi-dyn-129-114-108-164.tacc.chameleoncloud.org. [129.114.108.164])
        by smtp.gmail.com with ESMTPSA id 46e09a7af769-866537172e9sm7129126a34.2.2026.12.21.07.51.54
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 21 Dec 2026 07:51:54 -0800 (PST)
From: Yuho Choi <oss.patchbox@gmail.com>
To: Gonglei <arei.gonglei@huawei.com>,
	"Michael S. Tsirkin" <mst@redhat.com>,
	Jason Wang <jasowangio@gmail.com>,
	Herbert Xu <herbert@gondor.apana.org.au>
Cc: =?UTF-8?q?Eugenio=20P=C3=A9rez?= <eperezma@redhat.com>,
	Xuan Zhuo <xuanzhuo@linux.alibaba.com>,
	"David S. Miller" <davem@davemloft.net>,
	wangyangxin <wangyangxin1@huawei.com>,
	virtualization@lists.linux.dev,
	linux-crypto@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	Yuho Choi <oss.patchbox@gmail.com>
Subject: [PATCH 1/2] crypto: virtio - Disable the data queue done work on remove
Date: Mon, 21 Dec 2026 15:48:42 +0000
Message-ID: <20261221155142.705582-5-oss.patchbox@gmail.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261221155142.705582-4-oss.patchbox@gmail.com>
References: <20261221155142.705582-4-oss.patchbox@gmail.com>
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

virtcrypto_remove() cancels each data queue's done_work before it resets
the device. A data queue interrupt that comes in between queues the work
again, and the work then runs on the queues that virtcrypto_del_vqs() has
freed.

Use disable_work_sync() so that the callback cannot queue it again.

Fixes: 67cc511e8d43 ("crypto: virtio - Wait for tasklet to complete on device remove")
Signed-off-by: Yuho Choi <oss.patchbox@gmail.com>
---
Tested as described in the cover letter. Before this patch, unbinding
the driver gives, 3 of 3 times:

  BUG: KASAN: slab-use-after-free in virtcrypto_done_work+0x1ba/0x1c0
  Read of size 8 at addr ffff888004b44000 by task swapper/1/0
  Freed by task 168:
   kfree+0x129/0x3c0
   virtcrypto_remove+0x2e2/0x470
   virtio_dev_remove+0xb1/0x1e0
   device_release_driver_internal+0x32d/0x520
   unbind_store+0xdb/0xf0

With it, the callback no longer queues the work, 6 of 6 runs are clean,
and binding the device again works.

 drivers/crypto/virtio/virtio_crypto_core.c | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/drivers/crypto/virtio/virtio_crypto_core.c b/drivers/crypto/virtio/virtio_crypto_core.c
index ee83bf6568f0..65a941eef956 100644
--- a/drivers/crypto/virtio/virtio_crypto_core.c
+++ b/drivers/crypto/virtio/virtio_crypto_core.c
@@ -500,7 +500,7 @@ static void virtcrypto_remove(struct virtio_device *vdev)
 	if (virtcrypto_dev_started(vcrypto))
 		virtcrypto_dev_stop(vcrypto);
 	for (i = 0; i < vcrypto->max_data_queues; i++)
-		cancel_work_sync(&vcrypto->data_vq[i].done_work);
+		disable_work_sync(&vcrypto->data_vq[i].done_work);
 	virtio_reset_device(vdev);
 	virtcrypto_free_unused_reqs(vcrypto);
 	virtcrypto_clear_crypto_engines(vcrypto);
-- 
2.56.1

