Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.47
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796835287;
	b=5Wzwk2fv0NsOyhp4licCO+agAlI1dSB/rmsRBh8BBfOr9bZYmWTZ32s2XPsNJl0ZY6ph
	 1sAeaTL1UIIKunEvi6CM8+eBN68qKfRVz43rWfut18sQ24FJOnM7WXDXxK2gh955FElnV
	 Fk+XnnLs/h+HiyT8FBezsQnXJif/uNXk5cTcqUXXUEZHDHg6/Zyaswm3nUhIBSayPMI6j
	 37jLvApcOsgg3h/XwdzqHI0JRMWNrg/uv5m5R/AgK53rdXRUZKqtviATp6W4OJf3Ryyuf
	 PusDYPoY+lhQEXYmusMcw2cfgHK/ty82oYnztKZ7Yj//x/gl//4OQZgoIGvvo2pfDYg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796835287;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=9ENyUt0WI+RPfIejGNcjO1Jxi7MLIrS/5GgbJLiWAbg=;
	b=JREErI7NjTxsk0STIEIdlR90xvrv/N02kP4+P14IgyKtsFczD472bZOyQbTK1jvw46yo
	 xFDmajXN4Lxf43/04lHuaGhDWAz1WVq8FNjfe8EaNUbOcKR/eOwimassYWaBNlhY2RGCu
	 bC9rQLvy49Gq6StIPZMfN4qY73R02hvZaiLc0xmKUZIcpUz9JuaDh0nE+oc1tSN3eRMky
	 vUplSQuwND4PQBMAH3fVCChqGtR06SVuIrMY0lAonS/NELOp2iNgUCxLaIC7gUECuaUf+
	 WLJ/IZh+B8Zxd/XLUf7tNYk57/UYOGx3NvD9+OiFun1/yDEEpSIYPjy5Eg/Qf9WHSfA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=baylibre.com;
	spf=pass smtp.mailfrom=baylibre.com;
	dkim=pass header.d=baylibre.com header.i=@baylibre.com header.a=rsa-sha256 header.s=google header.b=JssLP1X7;
	arc=none smtp.remote-ip=209.85.128.47
Received: from mail-wm1-f47.google.com (mail-wm1-f47.google.com [209.85.128.47])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 11D61606A685
	for <linux-crypto@vger.kernel.org>; Wed,  9 Dec 2026 16:54:46 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 11D61606A685
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=baylibre.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=baylibre.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=baylibre.com header.i=@baylibre.com header.a=rsa-sha256 header.s=google header.b=JssLP1X7
Received: by mail-wm1-f47.google.com with SMTP id 5b1f17b1804b1-4bb64ef5a14so9459825e9.1
        for <linux-crypto@vger.kernel.org>; Wed, 09 Dec 2026 08:54:46 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=baylibre.com; s=google; t=1796835285; x=1797440085; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=9ENyUt0WI+RPfIejGNcjO1Jxi7MLIrS/5GgbJLiWAbg=;
        b=JssLP1X7MSrioByib+gebDKQiEtOij7sPDMbG3V3AQ09jIotM8ttpDSbM3vAsjxBn3
         A9tY2hr6Wo9q1BKuZFiBMlGtfijQkCw8rdGy+vn9b2KBHDuT3E7FS6q1Ey+7AKVnaH4o
         j7hT+qk1gCJdOXBrRFJVyZjHl112Rwh5rO8qe97GyVyKon/9suZrH/mZPzhmhs7uWKd7
         xAAF3hHDM+3E49OHgl6cNWZqou5cMYwdSx0S2rY/qzEBPTMSKT+cL7V1fM2uz6KEOxY7
         oa8yAYTOMUR5BuL6eLwtvtoy60LRRxaLH8hPkrmu3dh/UpMAlvVkUw1KQGrgaD9sN9bD
         HGlA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796835285; x=1797440085;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=9ENyUt0WI+RPfIejGNcjO1Jxi7MLIrS/5GgbJLiWAbg=;
        b=ZHNBLXAbORmCX/NSM3MqaiHDzGQTayEvi7/AwgpkotJB7fsGBFefojAuxU6QnCc9qr
         ErlD7RdNhVJGJuaNeA67KL14myobn3ICQ8Duf5A55wYET7s8pnXSK+RZU7oZwo1MKCog
         ggJ/4JtXqk1zQ/fvWTsCSKgc02XZwvGQcmpQsW1b4jHNlx4FM+M5EAdvvhKAnp0IqN6Z
         UnQpwakaCStqoZeO56y5/EkpIh5Q6if+KK7/O+ApBFzZ8Rw2mDZB1tLlnY5KMXPSXSZF
         tVcQfpK/Qug/omv5ZuOlkONuQTs6k90Pdv6/DziPRw6JZ8nW3YOizRLGi+YmhrCGYj9b
         3rYw==
X-Forwarded-Encrypted: i=1; AL+hErFV6GB8v9gOu/NtGQG3OvNr3K4SIy2RZ7pLr6pGzoUbZOCBUboNkYmku8gBMLiRk78cpGCa1Ztt9aJ8hTQ=@vger.kernel.org
X-Gm-Message-State: APuU4Z+s272pEpWEpHkw7Tvz9CYeuyWbzI3ZjsCfogMLxumhpGs3twUX
	4mIgO1uKNTLyugWYUBVwkYsGw/9ZvzSui4qDJh/HlKr5BIe/5zmvVQO4oQ2hFFSsddw=
X-Gm-Gg: AZFdTZchzZhH201Uq9AiMns00hzC8IWmTvxelSLJhu2Cb8PogwvPzem+S7pe1h/efJ+
	Tun4PuPqlwUJGVP4jPDC5kPImNF+ksWCtZDSOFVKRWxnHWWU4AC1eGqWTk7WsC6cXAdVRwSxz5F
	xrCjuhcBaH2bnI9ljRx9yfhlxRTmrrcJz+cngSA++nllcseDPxzSnzenfyTpzfyn86JUpx9C1Fp
	/EGBW7Pp0yj8cPlzkxEXTRyhVXGK/89fxAVksz2EcUzquWZ9IwJ1Cm7eqfDZC4VGH+Lcq4ugJ6S
	1+iL45P6FaNidDcj0FRTwgtIAoUnQqQP8+5bkNEAYgNQN+uM2lWJMA4NHAyzQ/04tPc9PoW6DMr
	E1nT/+1rnZXOuvbX+skKziy+dB1m1w29MprnnTi7nD89LTYtB1r8cNnfEdG5HmYjMOCYwhxTbUv
	Hjf8HfSnu+eFEw8GkqcuydFF5Y58Izq2HuUo6Q079eJ/x1KmjFp+EQpYtfVNTE9qr6y0qnw4c8v
	YU0tch1bTcQO/1kOQGVTvccdU0mTzFQulKgF5TVVX50ECnJQ/COU4gF5/8kbmzTkKncRIFhHfNi
	ccCU9H4tbWYo4HlxOIH0Qd8ldO9uk3C20r/QYKdhpsyxj0udRn/zrDXt4AYC7AV6nND6
X-Received: by 2002:a05:600c:620f:b0:4bb:e25c:e9f6 with SMTP id 5b1f17b1804b1-4bc0ed34186mr64450035e9.30.1796835285431;
        Wed, 09 Dec 2026 08:54:45 -0800 (PST)
Received: from localhost.localdomain ([2a01:e0a:1264:e140:4d18:9bd3:e16:ab6f])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4e023ca73ffsm7326509f8f.7.2026.12.09.08.54.45
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 09 Dec 2026 08:54:45 -0800 (PST)
From: Jean-Michel Hautbois <jmhautbois@baylibre.com>
To: Herbert Xu <herbert@gondor.apana.org.au>
Cc: "David S. Miller" <davem@davemloft.net>,
	Iuliana Prodan <iuliana.prodan@nxp.com>,
	Chenghai Huang <huangchenghai2@huawei.com>,
	linux-crypto@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	Jean-Michel Hautbois <jmhautbois@baylibre.com>
Subject: [PATCH 0/2] crypto: engine - two fixes for engines without retry support
Date: Wed,  9 Dec 2026 17:54:45 +0100
Message-ID: <20261209165444.627291-4-jmhautbois@baylibre.com>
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

While measuring what crypto_engine costs per request on an Amlogic
S905X (amlogic-gxl, an engine without retry support), I hit one bug
and one wasted wakeup. Each fix was reproduced before and checked
after.

Patch 1: when do_one_request() fails, the request is completed without
being finalized, so cur_req keeps pointing at it and the engine never
starts another request. With a test build of amlogic-gxl that fails
one do_one_request() in five, 10 requests out of 20 never completed;
with the fix all 20 do, 4 with -EIO. It also completes the request
with BH enabled. Cc stable.

Patch 2: every finalize wakes the pump only for it to find the queue
empty and go idle. Going idle in finalize, after the completion, saves
about a quarter of the CPU per request on a variant of amlogic-gxl
that finalizes from BH work, at the same latency.

Both were also run under QEMU/KVM with a test build of crypto_engine
that drives virtio-crypto without retry support: self-tests, a check
of every ciphertext, 8192 requests queued at once, and engine stop on
module removal all pass.

After patch 2, the "Only do teardown in the thread" comment in
crypto_pump_requests() is no longer true. Its branch was already dead,
since the only caller passes in_kthread == true. I can remove the
parameter and the branch in a follow-up cleanup.

Chenghai Huang's series [1] fixes the retry pump loop, which can leave
busy set on retry engines, and moves HPRE and ZIP to crypto_engine.
The two series apply in either order and give the same crypto_engine.c.
Patch 1 here also kicks the pump after a failed do_one_request(), one
of the cases their patch 1 describes; their fix is still needed for
the retry side. I had a fix of my own for that side and dropped it,
since theirs covers it.

Based on cryptodev-2.6 master, applies as is on its current head.

[1] https://lore.kernel.org/r/20261208141644.433987-1-huangchenghai2@huawei.com

Jean-Michel Hautbois (2):
  crypto: engine - finalize a request that do_one_request() failed
  crypto: engine - do not wake the pump only to go idle

 crypto/crypto_engine.c | 17 +++++++++++++++--
 1 file changed, 15 insertions(+), 2 deletions(-)


base-commit: 99f506c86bf8b6909564fff64eeaa64dec5996b9
-- 
2.47.3

