Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.210.43
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797868318;
	b=yD2zX81Vd0vYQTBWaSiRgZ0YRUkrrYh10gUgBG5bAlcsc22NGtR5L0obLa5SRIIKao9F
	 7najgl1Mk53J0xV5ALrFtQ4wopE7in7TAtwn/BHEEQiDiCM1C40G84qboX7Pp5S+g5EMm
	 Vj+BdT+PnYbaZ4GdUatgMmWXTOuBVGZ4vUgtiWGKmoJUtWBaYOm5oxhYQhKRgOa9CCQNq
	 95cizjXCpY2XqBSW2EYCVPziMfnNONtSrelwmTEtsy7vPSi4tV+OLZIxneuHZzXs8VrnE
	 8JZ7YKtVTit9LEWUytnBlHEILRp7E/rOV1HSZMbNaZ4QaFbDW0RDNflEcbDMprmFAsA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797868318;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=hTpgfV9NSbOdxglUF/rYwHk0N2Yy0854L7yCJOQ6DUc=;
	b=u+96n2cMQPr/nehbyqHmDk/eDFh3AiDyc21DuhgEcGpudJwHSRMeirZl9IR0YF+eJaWv
	 OC9Lqc5dqkTbpnDQCxS0UQ8TQTS5pdGurlu4hPH/+n7BmW506Ne3AJ7zAfzM1NeAyEvuS
	 Ojx1r9NH97RXYQw/eSG587EubwgtSbBsWLl4xbcVITY3FqUn3uLYZ9yrOSC7eg25QVpKh
	 5P1Ww1Zyc1zaaqkqm5fsFG63RlSo5fWT7WX7i9AHkTGsn2yaGj4Dh69vX+Jewa/xg+hWf
	 MiAg5iYbiCBAuUNPCF6/pn+V2xzmA1LnJtGcbsZaJM6YsF767rouFGFo80P4P5/IT3Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=rjt4+tQU;
	arc=none smtp.remote-ip=209.85.210.43
Received: from mail-ot1-f43.google.com (mail-ot1-f43.google.com [209.85.210.43])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 65C61606A680
	for <linux-crypto@vger.kernel.org>; Mon, 21 Dec 2026 15:51:57 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 65C61606A680
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=rjt4+tQU
Received: by mail-ot1-f43.google.com with SMTP id 46e09a7af769-86672d0af34so290394a34.3
        for <linux-crypto@vger.kernel.org>; Mon, 21 Dec 2026 07:51:57 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797868316; x=1798473116; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=hTpgfV9NSbOdxglUF/rYwHk0N2Yy0854L7yCJOQ6DUc=;
        b=rjt4+tQUABaFAZIu4EMGR4foyIlvDH2/Xk4uAz3v8X6lv1tvIMqn8vNod47CJhD3+m
         UYpk0/OCDDHHYFkfBpUoHPa1iqlXhqeFfukTQtzswq9sNFIJI6HscVp8ksz4Rkhon+gj
         16RRa7vHRTqN3+K2wYy6bCVQYjK0MpVnmvL0nygq4ni7wqMgAIzMYJP/1emz4unNjbmG
         jeqBPSq0uNTl618bPYQejHxCrFt0doh36JrypZNQDMmMVH15IJoLopClpTXOaR8KjMKe
         JVd2l3lTRFH20UV+MlTr6LlyxUI9RG+bTWstF1ycxaSZPIJy0FJvIYcSGhgyWQhjhMLp
         bNVw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797868316; x=1798473116;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=hTpgfV9NSbOdxglUF/rYwHk0N2Yy0854L7yCJOQ6DUc=;
        b=FOYzZtLtI3kQKfPYVCvMVffzK6CPWD9zYKdfpclTff3FpPsbT2wMvsMNltpaUCLMed
         l2w/s0r/xT1n4mM9C1/sIRgIpsWhWSWDTyi2RBZF+Xa15/0VNieZmTuAoizi9bDPE5rb
         DLVObn6Ko3yQlYrcxeO03xiq6rrLda4IuKCmROdMUhDYyT4IibVlAuBQXy3OoyY46g8X
         tBIZGV45uriYtPk2koTQhZmeUK8sSkYzKW6S27e8ESX7OUeTjytgaehKbhmKZcBrdJxd
         X97riaJYZzAnAyoUGZPF3KIEdZ9SJFSYZTV2ymOefyCI+9Z/a+X2bq/ZX+3NmLjYxu0E
         7QuA==
X-Forwarded-Encrypted: i=1; AL+hErET5QVfg4xWEgcMWfQV5qSNwb+Gjs17VE45RaZbvFA6SCS7HC5riFKxgOY6z6dPMQ857uqgv+LhoERbD+g=@vger.kernel.org
X-Gm-Message-State: AB4q+uH1cmeDS3nnVMnJyW299OYaDKZRLMO7v0qAVAQwtnMjPkvz3Fvl
	SVOvrbYYMAvzK8nu/f1qvjBK6e4bMEgXX76uJaua7VuhjFrY2XdTFRkW
X-Gm-Gg: AZFdTZcy6xs4dIVzqmmSz3OrAwJxgLSk8YfZMzU8q8LT6yQ+qhi4XWLtR16x3YWUN32
	15rxSvTRmthYro0yNIgq7U3ucgb43IS+lVym5Xe+H1izBAQh4JWvAkksn9BKJIKlXexL7VWozNE
	lwvVEMDnZAXJDQr32L6Lqi/MtZoTvKGZbY8pgqoqMW7faDwwQsDdhD2VylILxbng0x46+3rmSpW
	gkDGh+lHJW918uU2moCRmqTulou0Va3CW7+SF6Y7DZ8DXqt9JUeIW7MWRy1xj/58JV78ADib4Wg
	3BO0HShP71aPIhFoEOC/E/nvjKlipMFWpQNC2GLALLK7ewHq4UOk6Txj1JdH17K8gvju7gruSkw
	BhE0FCI60NLwiALJDvMC/mPQBFD9Mz61q6kZf/9NSOfwVkCIxqrCl0P6SOGgvwRoroczanDXcy6
	9Z0JUv0Ug38ZxCCPKkHLnlAo+HWv8b+YARX4S0fnX6seTmE3DV3fsiAgFvQNBpZd4ZeoefrZWU4
	sH5HLhljpwvvN5xqTJAYmt1IiCjxhKH97PtDlDdTFO9Y+z6eQlx9iJjOmp9fw/Gi3qx4MihYkpE
	Oe4QdV05wKNMSrO1bBTpejhHxbaN7kyJYlehJ6ZnNFbkoJ/Tx/TJ2F3rXPJJ6zSNZH3/qj+b0p5
	a7J0djndo91UmAfbjZUogHV3egxH73txdEIAJ8nNuWl9a4DyAWvud6Dyr6pFIPSqVz2z0KWSrFw
	UwndewaYLWN8JbCNbhTCPNXyKSxo1G6jSkKQ==
X-Received: by 2002:a05:6830:3495:b0:821:94d2:83cd with SMTP id 46e09a7af769-8664e5a31cemr6318705a34.9.1797868316398;
        Mon, 21 Dec 2026 07:51:56 -0800 (PST)
Received: from tempest-testimage-cc-centos9-stream-server-1191361818 (chi-dyn-129-114-108-164.tacc.chameleoncloud.org. [129.114.108.164])
        by smtp.gmail.com with ESMTPSA id 46e09a7af769-866537172e9sm7129126a34.2.2026.12.21.07.51.55
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 21 Dec 2026 07:51:56 -0800 (PST)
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
Subject: [PATCH 2/2] crypto: virtio - Disable the data queue done work on freeze
Date: Mon, 21 Dec 2026 15:48:43 +0000
Message-ID: <20261221155142.705582-6-oss.patchbox@gmail.com>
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

virtcrypto_freeze() resets the device and frees the data queues, but
never stops their done_work. A data queue interrupt that comes in
before the reset can leave the work queued, and it then runs on the
freed queues.

Disable the done works before the reset, as remove() does. restore()
allocates the data queues again, so their works start out enabled.

Fixes: fed93fb62e05 ("crypto: virtio - Handle dataq logic with tasklet")
Signed-off-by: Yuho Choi <oss.patchbox@gmail.com>
---
Tested as described in the cover letter. Before this patch, hibernation
with pm_test=devices gives, 3 of 3 times:

  BUG: KASAN: slab-use-after-free in virtcrypto_done_work+0x1ba/0x1c0
  Read of size 8 at addr ffff8880050e4a80 by task swapper/1/0
  Freed by task 170:
   kfree+0x129/0x3c0
   virtcrypto_freeze+0x226/0x370
   virtio_device_freeze+0x12f/0x1a0
   virtio_pci_freeze+0x30/0x70
   pci_pm_freeze+0x116/0x300

With it, the callback no longer queues the work, 6 of 6 runs are clean,
and the device is bound again after the thaw.

 drivers/crypto/virtio/virtio_crypto_core.c | 3 +++
 1 file changed, 3 insertions(+)

diff --git a/drivers/crypto/virtio/virtio_crypto_core.c b/drivers/crypto/virtio/virtio_crypto_core.c
index 65a941eef956..915b2b44ba55 100644
--- a/drivers/crypto/virtio/virtio_crypto_core.c
+++ b/drivers/crypto/virtio/virtio_crypto_core.c
@@ -520,8 +520,11 @@ static void virtcrypto_config_changed(struct virtio_device *vdev)
 static int virtcrypto_freeze(struct virtio_device *vdev)
 {
 	struct virtio_crypto *vcrypto = vdev->priv;
+	int i;
 
 	flush_work(&vcrypto->config_work);
+	for (i = 0; i < vcrypto->max_data_queues; i++)
+		disable_work_sync(&vcrypto->data_vq[i].done_work);
 	virtio_reset_device(vdev);
 	virtcrypto_free_unused_reqs(vcrypto);
 	if (virtcrypto_dev_started(vcrypto))
-- 
2.56.1

