Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.161.46
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797143645;
	b=RYHI9gAKrQu3DaQxWyBV1aYFlqeB2jAQYRbR+3GkNylHJECYFeBYBpOCW9tfIDQjq/1i
	 2WNGKsu+abVJIwsxgV1hgbjMz1KAx8Tgd0lzskU6qEsTldql0DCQKsZby+4loH4iXB3HU
	 +eB5vj8lQjAMuOQlxy7SkNoBjg1fQRqddV7kAn29gpUhw7jnBwhX/sF0aZkh1mV7t5F2c
	 X8aT32VWH1Hw7ETgHOUgzZW+qM9hY/ha/0mxlfOGPWZZHmb3u6iwgbWr+OAOS4IJUt3wT
	 EsZdpWF6Q2gPSxoYP6w/nyVSt3AkAbazjWOr0mfbyUsprg5dnP14VN1Ox6yWtmLZyKg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797143645;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=P/McvzuFcEYs1XmfKS4JQhnU70br6YbCQXMbWSIdVng=;
	b=RzanjoIXsbDGQTS+ezJ819A4YLnj5qIqSVjcTixVJsu9zeh6ilyRjkfS3ZNxUDby+kNe
	 8edBLfJqRBDyBP1vO1MZpHN7BqNMaQf+HXr3JQkavmqRB899KNw0kKSDsf4Imbg5cf+Gz
	 cG+Kh74GGcaw7Cln7CXA239szhXGJmqSjK+zHINtiZhgqP5IVwc903H6qq06wuv3CM0YA
	 c1fZcPSQ6h/AwUutHlZ7rEEeiOSsczO6d9uBMVxzLsipLmYXKWvaThXpcijedVB4+iKBr
	 WJOmqkV8T2Pf85fJc+gsBbhl6Ciei90C/sqBuM9ArpsMyWd0gcevz/2xv1orlAPg1+w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=nsRCcPx7;
	arc=none smtp.remote-ip=209.85.161.46
Received: from mail-oo1-f46.google.com (mail-oo1-f46.google.com [209.85.161.46])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C641D606A329
	for <linux-crypto@vger.kernel.org>; Sun, 13 Dec 2026 06:34:04 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org C641D606A329
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=nsRCcPx7
Received: by mail-oo1-f46.google.com with SMTP id 006d021491bc7-716c0217635so3045443eaf.0
        for <linux-crypto@vger.kernel.org>; Sat, 12 Dec 2026 22:34:04 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797143644; x=1797748444; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=P/McvzuFcEYs1XmfKS4JQhnU70br6YbCQXMbWSIdVng=;
        b=nsRCcPx7YYSXpwQC09vMPYgkWU2+XLKbfSlPXWYa0jgNk/ECVcL3KWqTK5OHYnh7tf
         qcecUB4Kj7mrjziMjTD5e/L7gTgvOV6OYsw2KAsWYvMmO/KqwfeWHvGK5I3yf5uTB5un
         JCsBEGXSJToIU1aWSqkRMi8joTZpYrffn+petQOhW/Zs+OMLDlDm4pgd+2b4RlR0kh6h
         01tB7xSK92GxnzzFxj9MAlF1hd483vtoRTUB4J7f1BtzXEVby5tcsUuWEFuZU6ayveSt
         t341BFFENrtCiTe0HK562uX7edSmlvn5mWDgMZz36wf2SxuiRLkuWJ5K75nbF4WqMXYH
         zRdw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797143644; x=1797748444;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=P/McvzuFcEYs1XmfKS4JQhnU70br6YbCQXMbWSIdVng=;
        b=03YHYw4UdC2Ubm6QUU62jud05N3KdxcK5+9T7l8DovhT+OiRFzQRkir1HeyEvGy31E
         QdCmRVO1+6Yw5qwPfKFMHlpa3smoOBHwjfW/vRGu+xY6T+DMV7KSS3wMI/uodMngRTj0
         c5gnRU6LU4k1oStS7uHwjJAQLWFGtVNAOvnz8+a8RgAuqB+DfOL2/e2ulVEJaNVA/vTM
         oBj/vZKV0waY3TTnFtcrdC/vOOrD+oLfzzVC+UFnqq6PiR7M24YAy82K3hWmBafWg3HF
         WPx0PdUfhyTltbbR2tysq0fbVfpoJyn7wfMzKpMZ+jTdMq/Fc7Mhh7aUNWLkvEG9cPYW
         9DUQ==
X-Forwarded-Encrypted: i=1; AL+hErEdCNaXye09pp3y2lZWaU1DuXY1Sex4PwBj1X6Iaj0i3uzyvfhkU9KwPqEnVZce8QhhpQXE2z8LXDOq3RA=@vger.kernel.org
X-Gm-Message-State: APuU4Z/37Pv+VDPhtlqd+26B88qXEN0mEVsG/GUwkOVz8BAJsE7fGqWx
	dWEW8pMFwTtxpMn6LmiAanZsvHEmb8glGMwc23AghycdDuST5scaYqnG
X-Gm-Gg: AZFdTZfpoBAEoBDzxU32/JbiLx8i07nyjyUIfWBPT9E36v7OhGzmgg6PAgMNulnheOi
	L29aI5ZI7F5t1bXGoqhLfrNUV2cQK1PRDcm6pIjeFwIgnI+e8teeNswYNf6C80I1pJ8bMlnBJjM
	4NWfIYZ8GroHJvCsS7iYEG4mq7USslRTY0qDf7Mo6meou3xHDxGhtA/Bo1jQO9hYY4sjYg8wJzC
	Q8pgOzpGIaZN/FPdvQoA0A9Z2uR+3n4lLYgzkIWTO4y0NaTmnw7iYRy5gEg68VCfJmE3CXZA5b3
	4h+6AlU2E3kIWShzOvComsFqIjRvdqRm5PHNJopgMwdOjTIQEDTu3ffdYS8a4OEVTAA9XqHpU4F
	uFJMhjFp7HkpN8TCfpCKC2LYOPVGv+sgxqQmUfB5Xfyzi3zzVeah5KlbJ7U+1+s4MLowf+g2EQu
	czBpac8ryb31yDg9CIjiYFVe3OuqskO6lsIT1/8ET7H+wXpORjpPxYbuesO75VMn8dEN8mzHk1j
	L6jkFxFe85asANplso+0dS7d9U3/hRw6C6JuwKWcsGxqazgqp4URZi12VMNJMHvsTxgDqcL0FS0
	ZagIELyDPy+NbkgfYMnSQS4pU6B1tPsGgq12gHsMfp4fB0ciOH8nwMbMl2At+qLdPRK6cl+CdHX
	iHrZ34AZ5i3jTeB7WJT6GfRb9X9XmKVP3xhW70ow31196RfopqKbIG8LjP7rgj8y9dbw=
X-Received: by 2002:a05:6820:2d04:b0:716:b936:7cf6 with SMTP id 006d021491bc7-71c5b7d6fe0mr3125423eaf.4.1797143643747;
        Sat, 12 Dec 2026 22:34:03 -0800 (PST)
Received: from tempest-testimage-cc-centos9-stream-server-1191361818 (chi-dyn-129-114-108-164.tacc.chameleoncloud.org. [129.114.108.164])
        by smtp.gmail.com with ESMTPSA id 006d021491bc7-71c5fc6dccfsm3367703eaf.11.2026.12.12.22.34.03
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 12 Dec 2026 22:34:03 -0800 (PST)
From: Yuho Choi <oss.patchbox@gmail.com>
To: Olivia Mackall <olivia@selenic.com>,
	Herbert Xu <herbert@gondor.apana.org.au>,
	Laurent Vivier <lvivier@redhat.com>
Cc: virtualization@lists.linux.dev,
	linux-crypto@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	Yuho Choi <oss.patchbox@gmail.com>
Subject: [PATCH] hwrng: virtio - use the virtqueue passed to random_recv_done()
Date: Sun, 13 Dec 2026 06:33:56 +0000
Message-ID: <20261213063400.1522688-2-oss.patchbox@gmail.com>
X-Mailer: git-send-email 2.56.1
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

random_recv_done() takes the virtqueue from vi->vq, which probe_common()
sets only when virtio_find_single_vq() returns.  The virtqueue is live
before that, so a device that sends a used notification that early (the
spec forbids it before DRIVER_OK) makes the callback pass NULL to
virtqueue_get_buf() and crash the guest.

Use the virtqueue the callback is given, as most virtio drivers do.

Fixes: 08e53fbdb85c ("virtio-rng: support multiple virtio-rng devices")
Signed-off-by: Yuho Choi <oss.patchbox@gmail.com>
---
An LLM helped me write and run this reproduction test.

Tested on 09a36f3815fa (v7.4-rc6) with KASAN, in a QEMU/KVM guest with one
vCPU and virtio-rng-pci. A test-only QEMU change posts a used entry and
raises the queue interrupt as soon as the driver enables the queue.
Without this patch the guest crashes in probe (3/3):

  KASAN: null-ptr-deref in range [0x0000000000000048-0x000000000000004f]
  RIP: 0010:virtqueue_get_buf_ctx+0x2d/0x2360
  Call Trace:
   <IRQ>
   random_recv_done+0xd0/0x180
   vring_interrupt+0x204/0x560
   ...
   vp_modern_find_vqs+0x7f/0xd0
   probe_common+0x31a/0x6f0

With it, the driver logs "input:id 0 is not a head!" and the guest keeps
running (3/3). Without the QEMU change, both kernels boot normally.

 drivers/char/hw_random/virtio-rng.c | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/drivers/char/hw_random/virtio-rng.c b/drivers/char/hw_random/virtio-rng.c
index 45d87c0614a5..24b661fcb088 100644
--- a/drivers/char/hw_random/virtio-rng.c
+++ b/drivers/char/hw_random/virtio-rng.c
@@ -45,7 +45,7 @@ static void random_recv_done(struct virtqueue *vq)
 	unsigned int len;
 
 	/* We can get spurious callbacks, e.g. shared IRQs + virtio_pci. */
-	if (!virtqueue_get_buf(vi->vq, &len))
+	if (!virtqueue_get_buf(vq, &len))
 		return;
 
 	smp_store_release(&vi->data_avail, len);

base-commit: 09a36f3815fa2b8b490d085bd52abe1817fe9b25
prerequisite-patch-id: 640a8ecb80e9f0b97e932e872245fe9c16bbfc40
-- 
2.56.1

