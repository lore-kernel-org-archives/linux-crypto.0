Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.210.175
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797154448;
	b=WmM1j+0mwxAESdSCr9JuB26VLjiX0/pZ5VILzPx0mlEHyz1LnYZxwnt49FVJ/HY0S3MA
	 b3vJL4cxXK41vLDCvObsIj11NTe+jW+o72mflmWcWmsp5foCat9HTckNklckIz3Dx9Ljl
	 sFYpk4B9APO1tpoR+jog/vKjynmK8rvPdeAiRpOJkClwEd/+XSjme8RUU2FP81QLQWW+o
	 2UvsuJilZeZbtLQbznBi+7PPUPkbvb32yahRNsrft0bODKqBI/3MfvCZydQNdpTfXqOA1
	 OnhddbqsheYKuf3EKEMRNMsw7zqm+wjs7tRJmh0vxHEebpyqf7V3OtqP5ioB2ELu54w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797154448;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:MIME-Version:Content-Transfer-Encoding;
	bh=JNU/PYEsK0APyaaKh6UQFmv116jDSBKzCn5UIxKqkmI=;
	b=cD/o2p5sE28HF2MNkRI23yM7czzm0n+nkTdu7zeVFffGJWitC0Ci/I04zK/iF6VRgzW2
	 OvHiJK3Eb7WCJ8pDTTgn6Oq31LFVZaiyXEOF0sFSNSAtGm+/jswNitPUg6rbd7U4GaNG2
	 vC6HJxyn/QiJ7Q0o+oDe32Uw3/xV3N75oFW73nU8Vq8Bous0RIKeVmgLGOob/Ojp+Eu1+
	 iwLkk/JZD72St+hhIGsDIr/uI/MaRSsYy3MkDtWI0b+s9ZqDPPFEOH0LAX2bclEmK5QtC
	 Spu0heDVIbOgflwo3YZbolHSlJMRJg/jBF1nFdpcdGMbUlaueC7w7IdCvVJ/hRF9w7Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=HHCuAuDr;
	arc=none smtp.remote-ip=209.85.210.175
Received: from mail-pf1-f175.google.com (mail-pf1-f175.google.com [209.85.210.175])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0B378606A31D
	for <linux-crypto@vger.kernel.org>; Sun, 13 Dec 2026 09:34:07 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 0B378606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=HHCuAuDr
Received: by mail-pf1-f175.google.com with SMTP id d2e1a72fcca58-8d1aec63541so1291571b3a.3
        for <linux-crypto@vger.kernel.org>; Sun, 13 Dec 2026 01:34:07 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797154447; x=1797759247; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=JNU/PYEsK0APyaaKh6UQFmv116jDSBKzCn5UIxKqkmI=;
        b=HHCuAuDrF7h1mX4iHIoEX1t9dzYVVBRWRN9bHv0uQ+UdeRXYXjmgL9i92w1sgiUkv2
         jZUIdUvliv1U8j91y6bfCTIm1ALSQtAfAYz1/Z6OyCzQD1G/YG0RYU3SXGyrUVOPO4OH
         giwCczd7Ikvfhojz8BFWdmtfn7IKZ1929gECsR11wMpC1r+VuF/26y1jCxN2sKpXEg52
         jqte10nX32foxtX1V6nvFNzf0kwRJAlPQvH/ppqSgYboX+hPpBB5X5nY91enTkD1r1JH
         vK5021VyUNeWM/GFMmPngaXuvCyqfM2bSx5bxawoCON1qGzjLl2WT5QIaNomH3ASuVLu
         lJcw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797154447; x=1797759247;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=JNU/PYEsK0APyaaKh6UQFmv116jDSBKzCn5UIxKqkmI=;
        b=OCbfXr7JKuFxPsQIRPg2q+8YGT3EvWPmN/04pd5jvxthiwdg2Pb1lO4HoQfKtKA+ZR
         SJUEYUQlufJN5WVlX+8uQhf+yOhux/bVo43HiF7EZrr2XMB24gc2yMaAsL7PiMf815T1
         iaQlgAXuAP//D0KcWnuCOrHb8euSWn2I3Y5LqO7i8kDxNVwbgVtNDV8+wOCVYTXdFq7l
         VqXUfhJEn9K9huhPbTv03Z9uYABto+73HvYQcUdySlyY4yMEfjEGlNRILZ2CuMd+WIDo
         bHdVIPYbL7kUC47o/22TD9osqMjns6cjVNesiLNamqzGd7qK/i9ANBPZAKDUAhaiUT+O
         3Nig==
X-Gm-Message-State: AB4q+uGmCZnagSiyPLYp1QHiH/leS1vVITz2JmG3GXdUdt76mE6BwF3W
	r4IAkCsKjZIqk6O3RDjRyn31029Dr6q7pS78zAV5wshGxRNpVxGSLlAR
X-Gm-Gg: AZFdTZcjxfTZnLbZPWOXisVfxyziies6R6rAVNOe5EfWcPVCDEGjf8KnaX6lKkZmz5I
	5EIhs9X28ZCT5QvUIGMXS2StD2wAxe62GXUF3MvyKPAdbNvwQzToC2M+IBoB9Y6hROa3jWDoQyY
	GE8vNsljVm8JhvG2tgpeHwOR+Mg5r7TTW2nVvRjDmpb5Jqk8JvvTARGucjEWXH8zIJWd7D0u4vO
	kXk008wW3CkUWPk9ipFba18VC6HkDPLggOr4CvhvyOMukxUQrG/V5FUJrHamtIgRi20QVbjtfNQ
	Wl9JoRk61KNd7eZJV06os+/w+ISmHJ7WvHhvNxSh2N0ZC27e/CEPiOL2/S+bOfTsv0JaKHSgilD
	3wIA8pmztLMNw8lG2IBUd1qMvXfwd9wu4ftl5VdHby0YIvMU2NTL4fXjNVspLwFrzIConibhsZv
	3b+pK0XK7Csai7Bg0VkUEV0Z35nwGsKpg3XjOd7vpeQpcK7JzfqD+epSzkXmAGkdzeksGgmbCa6
	PlOYBKG4w42T+TO3qQNyNZDiRkDdWleQxPHw0eao9WefWZZZLEn2W+p0p6Rw+DczsCth4wRVppe
	QJLPO9+g5dAtpv9gQUYFMfdgo01WKVy181MWN11ApPkL0CfuK3fOf/BHO28+iQtjO0G3UbCnyZ6
	uwRmVNyaytbFbmajc3RwkswbUCnvEzzhwX/gDZu3NeQDarbNOINx9LwIQn6bJvx8HY4uhVSHYGr
	QoTACukQVf8X2avEwTCwX5vQ/xjGcYf/FHPBfh1o415CtzOHrHHvv9NZynKP8=
X-Received: by 2002:a17:90b:5348:b0:3ac:9772:8da3 with SMTP id 98e67ed59e1d1-3b8e9fd50d2mr2035822a91.31.1797154447322;
        Sun, 13 Dec 2026 01:34:07 -0800 (PST)
Received: from ryzen.lan ([2601:644:8000:37f::e34])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b8bc42d334sm5782898a91.3.2026.12.13.01.34.05
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 13 Dec 2026 01:34:05 -0800 (PST)
From: Rosen Penev <rosenp@gmail.com>
To: Herbert Xu <herbert@gondor.apana.org.au>,
	"David S. Miller" <davem@davemloft.net>,
	James Hsiao <jhsiao@amcc.com>,
	Rosen Penev <rosenp@gmail.com>,
	Christian Lamparter <chunkeey@gmail.com>
Cc: linux-crypto@vger.kernel.org
Subject: [PATCH v3 0/7] crypto: amcc - fixes for the crypto4xx driver
Date: Sun, 13 Dec 2026 01:33:53 -0800
Message-ID: <20261213093400.3369899-1-rosenp@gmail.com>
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

These fix bugs in the AMCC PPC4xx crypto driver (crypto4xx), found while
working on the driver on an APM82181-based Meraki MX60.

Patch 1 adds the missing DMA barriers when building and completing packet
descriptors. It also clears the stale PE_DONE bit of a reused descriptor,
so the completion handler cannot take a half-built descriptor for a
finished one.

Patches 2 and 3 make probe allocate all algorithm wrappers and set up the
TRNG before registering any algorithm. A registered algorithm's
self-tests can start on the engine right away, so probe cannot safely
unregister it again when a later step fails.

Patch 4 stops using memcpy() on the cache-inhibited SA and state record
pools, where its dcbz takes an alignment exception. Removing those traps
also made batched requests up to 3.8 times faster on the MX60.

Patch 5 fixes the DMA mappings: the source was never unmapped, the
destination was mapped and unmapped with different directions, and
neither mapping was checked.

Patch 6 fixes the inverted AEAD error ratelimit, and patch 7 wipes the SA
key material when it is freed.

Patches 1 to 5 were tested on the MX60 with the driver backported to an
OpenWrt 6.18.64 kernel, together with the first seven patches of the
follow-up modernization series. The full crypto self-tests pass for all
six algorithms. A test module comparing the engine against the software
implementations, with random lengths, scatterlist splits and in-place
requests, ran about 4 million requests without a mismatch and exercised
the backlog and ring-full paths. With CONFIG_DMA_API_DEBUG there were no
DMA API errors and no leaked mappings. Patches 6 and 7 were only
compile-tested, as were the v2 and v3 changes to patches 1 and 5.

An AI coding assistant (Claude Code, Claude Opus 5.5) was used to find
the bugs, write the fixes and the test module, run the tests on the MX60,
and draft the commit messages and this cover letter.

Changes in v3:
- Patch 1: write PD_CTL_HOST_READY with WRITE_ONCE(), as the completion
  handler may read pd_ctl concurrently once the entry is marked in use.
- Patch 5: unmap with DMA_ATTR_SKIP_CPU_SYNC on the busy and ring-full
  paths, as the engine never saw the buffers.
- Link to v2: https://lore.kernel.org/linux-crypto/20261211224859.570943-1-rosenp@gmail.com

Changes in v2:
- Drop v1 patch 1 ("fix scatter ring full check"), which was applied.
- Patch 1: use smp_store_release()/smp_load_acquire() on the entry state
  instead of open-coded smp_wmb()/smp_rmb() (Herbert).
- Rebase onto current cryptodev.
- Link to v1: https://lore.kernel.org/linux-crypto/20261127040423.1023233-1-rosenp@gmail.com

Rosen Penev (7):
  crypto: amcc - fix missing DMA memory barriers in descriptor handling
  crypto: amcc - allocate all algorithm wrappers before registering
  crypto: amcc - set up the TRNG before registering the algorithms
  crypto: amcc - don't use memcpy() on the coherent SA and state record
  crypto: amcc - fix the DMA mappings of the source and destination
  crypto: amcc - fix the inverted AEAD error ratelimit
  crypto: amcc - wipe the SA key material when freeing it

 drivers/crypto/amcc/crypto4xx_core.c | 241 +++++++++++++++++----------
 drivers/crypto/amcc/crypto4xx_core.h |  24 ++-
 2 files changed, 178 insertions(+), 87 deletions(-)


base-commit: 33ef9b450225bf0e6d6578849a4491476db4c232
-- 
2.56.1

