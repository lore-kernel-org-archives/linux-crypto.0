Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.52
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798533746;
	b=NSr2Zxsmejvil7t1d23g43WQ+Cg2RZ1ztsHPEFYcd8e6M3Hos9gCOP0fsF0vrBSwfuTq
	 5Ju0nBoF+HgAsN76eXtmOhg/e1f+yEG4Pg9i54t5TSWYXvZpY3xVw4ddFEjTbV/C9FCM3
	 PqfdgHb4ygeDZ51Ker8UTCqxiWoX0BTr+TulLfWbUE/ILb+5XDngHmOIIZw0H9lFKi48l
	 G6siIA47Df6fbb2NoHV3YJ3bt2zDHIRNR1PT5a1sTt9fq0+ZkFJfGm0o9aXnuD3TLaoZR
	 EOnzLd6MdnuXyyX358QcuFWP5Vj7r5awScCnp9ve0a4BSv369glLtl22FyyaM/UEgKQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798533746;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=Ee461J4HVYRZ1idLx+plj0pTt6CiCgCIGlSEq0iU72U=;
	b=EomTx2c8+lVnF7MBbOWmzzCrfqoYMPOmDm7OABuxyVQh/TGfoSxT4492jILpvlkEQivN
	 VgKbQCdul0F+kOhi3rLhHezjO5qk+rBvaU4yY7FNXbUnr3GlZpzlYFYimFmXfgFgfCqwQ
	 CuH6ofB0pyKvf/9BadfhCCb31hEyxBRhHLr/U9cwlLHEPG45s6/HYxPYNbyQQ1UI+LoNF
	 HF7453RdP2nFQvdiSphH0tpB9iQLPqH9NYhfpqZZ3WMgmdgEK9B7adbp43y2Z0P90Omsq
	 tizqLgvDXVEWXuKpIGM02+xogy9xGonyrQ2j0kYnmixtMR47A2d8vnbBPBLxfSzwffA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=baylibre.com;
	spf=pass smtp.mailfrom=baylibre.com;
	dkim=pass header.d=baylibre.com header.i=@baylibre.com header.a=rsa-sha256 header.s=google header.b=QA+bFH29;
	arc=none smtp.remote-ip=209.85.128.52
Received: from mail-wm1-f52.google.com (mail-wm1-f52.google.com [209.85.128.52])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 86C36606A31F
	for <linux-crypto@vger.kernel.org>; Tue, 29 Dec 2026 08:42:25 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 86C36606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=baylibre.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=baylibre.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=baylibre.com header.i=@baylibre.com header.a=rsa-sha256 header.s=google header.b=QA+bFH29
Received: by mail-wm1-f52.google.com with SMTP id 5b1f17b1804b1-4bdb10988eeso47224105e9.1
        for <linux-crypto@vger.kernel.org>; Tue, 29 Dec 2026 00:42:25 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=baylibre.com; s=google; t=1798533744; x=1799138544; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=Ee461J4HVYRZ1idLx+plj0pTt6CiCgCIGlSEq0iU72U=;
        b=QA+bFH29J/d8B2wn/42LbQwFO0cBHawghoYJY+9ptWXPTCNAHv9AwWqSCWvYbXfiqA
         h1FQPNx8WH/PmFG/i+rFrFt0mPlFEa3arIDFCcZuYYRskQ7VjXgdexuy6pwxxgFU+yH9
         Jagm05i/8HBNIKOg2uu+YwRnr+sjdTigx30R4EWtn0f+iA3BxG+BC2iX+5uLyQaA+zr5
         V1ShJQGWppVkc5zlhFr0cGe6yZSDH5pb4ocC+3qKzrI4PqCLFqZ2F4xU1iWn6sA56bRu
         OyGsy20i7LxL4M4swhADIlrZLpSy5BtMIDuAHFhDBpybSg/w0B13D0uuE/nn2u4aRoa2
         pY4w==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798533744; x=1799138544;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=Ee461J4HVYRZ1idLx+plj0pTt6CiCgCIGlSEq0iU72U=;
        b=CAnczaWJZ8Ve2D+phmRT9rPRdsNgFqey7OhWM9JljhG2e+cGEYxHk+Jpq85Du2yDF0
         pnTe+A6xfB1lp1xTqmYyyO3Lwyq0pFzF0Tms0exGsTNQKj/d9Mu4OPM4YAl4cw4RR4xW
         YqzwhAvkE3wRF9j9MseFMLJtGngOV/TnKG9uT5opXZjA0WWu0X6Zh9RE9Dw8WDNi5lXE
         G6ljMe9PGqtPG7QKHjzDemgBD3l52mFmg3wNMC+4AL0OlW7+S7GPDwAshlSZJ+sdbQqQ
         ZVoCdsWvpvPon36CFnUwa85CpvPlNXOCLI886ik1mXshO27TASVz5gISzGcGTnhj26oR
         z1Rg==
X-Forwarded-Encrypted: i=1; AL+hErG9rUdN4OSAe9gc508UrZ5wQJlqBQ/9aL0Khv2ikV7rCd4eQ2Va9/UE6RXe3hq4Qk454fM2mZaXh8y99Wo=@vger.kernel.org
X-Gm-Message-State: AB4q+uEfl/NFky+YO7DApEXlWtDQUeaiG1aAKgZaNABt070foKFOPgox
	AlF6vS88VM/2AgnpDagVjUEgi3NqVGMzOc3lKdGJ07wM9g7hIAZSe7/d1/08w0NS9Qo=
X-Gm-Gg: AZFdTZfmn5InDR8NcRGHcZdkuQ4/+tukGr/jQ78n63KeUy+sXsUpLJI19dRt3t4MSPO
	bDM9mtrIzQADTV7sbPKW8PNoMUr4qdxP44L8z27vR7zxyvdZ2lJjM8cag7Fc1gqEuiYlvDQP2aA
	dWl0KtfpFlU1tTy2GuJf1aWkOh4b8fJrTNojun8OSWSbQ8z0qtTS41c7KiUHhWmbPEsF0qU5SAm
	trRKoAIs2dKxXUxbm9IkrUAILYPhXkHvvxXQPzPg3Ntcjc4Kg626ECc47wrk4XbUyyeUWe7jCYb
	6Lsnb9NUZ03SOsPnjJE4caHGvYBkFFGJ505eQBCB+4JO7dLZE3RVBqnQ7bzWtaMZ8bgd3jIYgsy
	n5pTIIvT+fjzlrDiI7E42mheX+opJjWls7MJ/C+xvc7YlYro/JZyPiPaAdomjhcIlZf2fbkfLHb
	MnI33Ae9G2/DE1O74qvooP5mibxcnj/HYw43OcORG36l38b+MWjHyPbr31mlNknYjwAY3bx/SpW
	FaOHKmcX4rf5jOGwMhnwynPAfPwdHyZDJiMFeyxj2fJu+Di2iKtEPQaN6o9kynFEGdaCaH2qhoR
	V/QtkUkfp5sXBK/CtGidRlb+B/jqmEBqkGyNRCnFchLiahXkkY2AsdLwxCWTpn7e8qU0
X-Received: by 2002:a05:600c:3e87:b0:4bd:b783:56e1 with SMTP id 5b1f17b1804b1-4bdcf85bc2emr333493985e9.4.1798533743975;
        Tue, 29 Dec 2026 00:42:23 -0800 (PST)
Received: from localhost.localdomain ([2a01:e0a:1264:e140:4d18:9bd3:e16:ab6f])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4f13e47cc58sm39350605f8f.36.2026.12.29.00.42.23
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 29 Dec 2026 00:42:23 -0800 (PST)
From: Jean-Michel Hautbois <jmhautbois@baylibre.com>
To: Herbert Xu <herbert@gondor.apana.org.au>
Cc: "David S. Miller" <davem@davemloft.net>,
	Iuliana Prodan <iuliana.prodan@nxp.com>,
	Chenghai Huang <huangchenghai2@huawei.com>,
	linux-crypto@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	Jean-Michel Hautbois <jmhautbois@baylibre.com>
Subject: [PATCH v2 0/3] crypto: engine - fixes for engines without retry support
Date: Tue, 29 Dec 2026 09:42:23 +0100
Message-ID: <20261229084222.252318-5-jmhautbois@baylibre.com>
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

Two crypto_engine fixes for engines without retry support, and one
omap-sham fix they need.

Patch 1: omap-sham can free memory it does not own after a failed
runtime resume. Patch 2 exposes it, so it goes first.

Patch 2: the engine stops for good when do_one_request() fails.

Patch 3: do not wake the pump when the queue is empty. This saves about
a quarter of the CPU per request, one request at a time. With 4 threads
nothing changes.

Tested with self-tests, data checks and injected failures: patches 2
and 3 on S905X and under QEMU (virtio-crypto, with lockdep and KASAN),
the whole series on BeagleBoard-X15 with one of its two SHAM instances
disabled. With both, an older omap-sham probe race can oops. That needs
a separate fix.

This applies before or after Chenghai Huang's series [1].

Changes in v2:
- New patch 1, omap-sham.
- Patch 3 (was 2): release cur_req after the completion, with busy,
  which saves a lock round trip (Sashiko). Measured again.
- Shorter commit messages, code of patch 2 (was 1) unchanged.
- Rebased on current cryptodev-2.6.

[1] https://lore.kernel.org/r/20261208141644.433987-1-huangchenghai2@huawei.com

Link to v1: https://lore.kernel.org/r/20261209165444.627291-4-jmhautbois@baylibre.com

Jean-Michel Hautbois (3):
  crypto: omap-sham - resume the device before preparing the request
  crypto: engine - finalize a request that do_one_request() failed
  crypto: engine - do not wake the pump only to go idle

 crypto/crypto_engine.c     | 24 ++++++++++++++----------
 drivers/crypto/omap-sham.c | 10 ++++++----
 2 files changed, 20 insertions(+), 14 deletions(-)


base-commit: b4ad2021a7c1b66188b13649a5b6c10c13dd6f56
-- 
2.47.3

