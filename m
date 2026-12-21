Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.210.42
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797868311;
	b=DUOMvHAh2BU+qbHkFGxbuY27jc547AK8vM3FAeqMmR7UGl+72DnngzQNoGe0Ni9kOC6V
	 UFZ12lFk657mqPNTJMyCLQ09JZMOBDsobpxj7Xf8k4bsXV5xSxmLWYZcKTE6kpARdBPkK
	 noQD1AhxVDMC5yllvtBnCVOufqKINLS/BXoNeHSXVI+fIo8RkGOlRIJHrVYwhFvBZQJiE
	 qMjmsTloqMKhu1FnpIIqCHOhawGieqB918ekGOiATwHyzlgIoh6rz8XPUUYwGnKxxXu4T
	 N3DLK60qqOQF8CQ6i5kgOpXciokyRrsu4triifxULXaaGHCHE1IoFyKZCGsVjpOGK3g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797868311;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=mhluDG+UdCJ2fllONaRNE4JS6iuVjBP9WXIorxpgnY0=;
	b=2Yo/ACd7w/PawYAoB0g0J8D2v12BtrlblHSaaqG5O6iRzbHBjDE1bn2ef8oaB4YU2SOs
	 PsHyTYuDltfxlxoru30m0CGm3QzdL/Z5ALkrFbimRXj/bSxFmN4f5B7Vs75KmOTEoszbf
	 VZhZMcftghDxxnaWzXRnjm1sy5dhol+VbjJmEouLrMLdfxQtwVw2FsWwPQ9pLt35tW2v+
	 LuQohU0LszOt8Sunp1J0Q2CwAAR+G/CQ5GyVi7aZTvblS/8LmtaW50RbzX6xsgAz327Pp
	 SYVA4t7+DkWVPxWqmGkPEpnuwLKWnLnbhX7ePkcqJ0qR46q8Sxt++iBIABomzRPOgaw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b="R8j/Haru";
	arc=none smtp.remote-ip=209.85.210.42
Received: from mail-ot1-f42.google.com (mail-ot1-f42.google.com [209.85.210.42])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 101C6606A333
	for <linux-crypto@vger.kernel.org>; Mon, 21 Dec 2026 15:51:50 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 101C6606A333
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=R8j/Haru
Received: by mail-ot1-f42.google.com with SMTP id 46e09a7af769-8650c6922d4so1685893a34.1
        for <linux-crypto@vger.kernel.org>; Mon, 21 Dec 2026 07:51:50 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797868310; x=1798473110; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=mhluDG+UdCJ2fllONaRNE4JS6iuVjBP9WXIorxpgnY0=;
        b=R8j/HarusS+iEg31FzaC2kt/zNZ9Fa6T2mYY5Zr00QXxiStwZXCtQ427ANa2iIb+zC
         ph5MWNGhk5FyDrj1Y9L/4WS3WIJf1WiemAeY25V9NMYlzZQLNG0CQFiaobXXPlKwSk9+
         jwule2SdLRjVnKhHAMTfWcqUlqyJIZs2JDbn8Cfs1pReSHUifPgWSLj/AGH7smYN+5h6
         0gHU8oxNyqGj1GwKDtquntzvBiONXMU2A0RkfdRNOFi0c6uErwAEpFwmsscNBBjN9AFk
         6/YLkANOG8YIxK+pANVfapFhPj5KBFHs9fHMhZQ0urEuCkSsGQstr0PKI+dsY6ZD2YX+
         Bclg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797868310; x=1798473110;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=mhluDG+UdCJ2fllONaRNE4JS6iuVjBP9WXIorxpgnY0=;
        b=QAFvBqP+AU4/7MDRsBDuauyR/oniVItgV0opM86NHzxbJv1ZKJoHV9/hHTKlVZUpJz
         t3vxsg9FFL9fdiyWigluNbIgz4wNcKgPQDvolybDjbVB65DQxUWZEM5y4fuxE+sg/JVN
         /gLuqSvkfNKbVpn8Z1vC/rIHkiWOvEaoCSJSHIb27jPDSPXoUObaOSGhRT2XyYObjd2g
         6QwGZoeFVlObKnhebkD+ImldPPOvdaBr4EbY3Ohr8fllOB6a1VcIjTwGjkj14YMy2G0s
         fkEUM4pxa+p47Nt0JrARfJxXi9gmR/iDa+ECDzBFVUfKGg0LiTLPBKbamZf/2wO6l0rb
         voLw==
X-Forwarded-Encrypted: i=1; AL+hErGXwpg8wwsgK2dF89Ly9FTU00ZIH4P6l1EketmxZxchfPbmY/aVfBOWgfM3hXT83+RkOi+TEQJSAC38mm8=@vger.kernel.org
X-Gm-Message-State: AB4q+uGWu4pOz5FlQmI0FB/wUBYjSN/6WIdvef13GAYTedqeNGd64tZf
	MyxFuX8MHnGgj8sfjLaMvyHmuIbaQXmN8eturCC+9FB/Ov0s4rohLJEk
X-Gm-Gg: AZFdTZdiPx07Yx8GQsEP8V9Z5UFYAD3GY8du3P95QfHjzpb+N0bPQqHJ2+Ceq82GhYQ
	pv3tcGamLwwNkXvaAzDjJHwdGT+pr98VM7n1/wH4WZxzPz6jqxb7N0Rg9WBLZldczVu8qijUYR2
	6yZcUTzYGp6rYtCOIzQrT7YU9hYIkolGd5Kg+x8HxYWtIypTAdxwdFeQ0XIGjZPIRT5OhEuWFfH
	QYXZ50dlM5e2eAarvPXb4Q67Fu6GBinlMZDoJ3cGsqxj8qAPgxqztXqo3+wJ5xN/QF8oj7wWJNu
	vxtbzNLj9t5j21vVJiQWswQs+HxWC85yR6crcFQgogxtz4wfGIq6lCVxwyLU/cMrr6xSakAU2VO
	GHTEJMAhErmF1AX29gaCY05pe7Aqe3vqmb/ljUZ4N56I8GsWjp4vBbYDGXv8c332cmz5GE2VCaR
	Q8O3XMUe1pQtlUl8/9uAOh/9qNxTfu/vQU2pOaANlB/stlhRNHx4LZUYPDVkM8aB/5itMUQpszv
	UBVAliH5v8MOdh6UXiFyVcoU/oZQWnj+b1YcnN0HojE4yT0jUhcLAKv0TCycq3JbjUT549z3pDk
	wfQHGnn7rULmXNKevCVacWlMwli61rNFHzEeuJBCz1z6VBcyxrqDnEFURhN/MrhqKp0o4+ap7bU
	Ig7egt1fDpfeLTF1iiYmbTzLrCk7wX8nVcBt4XE5Km6y6TNw6AajlVL8IVvRqaCXnyRNQCE5Y9b
	vjyO/Lwv14efJU
X-Received: by 2002:a05:6830:448e:b0:864:5160:dfac with SMTP id 46e09a7af769-8664e538f0bmr5784705a34.3.1797868309959;
        Mon, 21 Dec 2026 07:51:49 -0800 (PST)
Received: from tempest-testimage-cc-centos9-stream-server-1191361818 (chi-dyn-129-114-108-164.tacc.chameleoncloud.org. [129.114.108.164])
        by smtp.gmail.com with ESMTPSA id 46e09a7af769-866537172e9sm7129126a34.2.2026.12.21.07.51.49
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 21 Dec 2026 07:51:49 -0800 (PST)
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
Subject: [PATCH 0/2] crypto: virtio - Stop done_work before freeing the data queues
Date: Mon, 21 Dec 2026 15:48:41 +0000
Message-ID: <20261221155142.705582-4-oss.patchbox@gmail.com>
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

virtcrypto_remove() and virtcrypto_freeze() reset the device and then
free the data queues. A data queue interrupt that comes in before the
reset can leave done_work queued, and the work then runs on the freed
queues. remove() cancels the work too early to prevent this, and
freeze() does not stop it at all. Both patches use disable_work_sync().
The probe() and restore() error paths also delete the queues without
stopping the work; they are not covered by this series.

An LLM helped write this letter and the reproduction test, and ran
the test.

Tested on v7.4 (87b69755cfd3) with KASAN in a KVM guest with two vCPUs,
using test-only changes: QEMU completes a data queue buffer and raises
the interrupt when it gets a kick with nothing available (standing in
for a request that completes in that window), remove() and freeze() kick
dataq.0 right before the device reset, and done_work waits 3 s before it
touches the queue, standing in for a vCPU the host does not run.
remove() runs from a driver unbind, freeze() from hibernation with
pm_test=devices, each on the vCPU that does not take the data queue
interrupt. With the crypto engine thread kept on that vCPU, the
unpatched kernel reports a slab-use-after-free in virtcrypto_done_work()
3 of 3 times on each path (details in each patch). Without that,
stopping the engine thread can wait for the delayed work, and the report
shows up 2 of 3 (remove) and 2 of 5 (freeze) times. With the series, 6
of 6 runs on each path are clean. W=1 builds of the driver show no
warnings. No crypto request was sent after the thaw: restore() allocates
the data queues and initializes their works again, so the disabled works
do not carry over.

Yuho Choi (2):
  crypto: virtio - Disable the data queue done work on remove
  crypto: virtio - Disable the data queue done work on freeze

 drivers/crypto/virtio/virtio_crypto_core.c | 5 ++++-
 1 file changed, 4 insertions(+), 1 deletion(-)


base-commit: 87b69755cfd30f028f8f8822a7f1ea88036f7d88
-- 
2.56.1

