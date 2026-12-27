Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.171
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798412057;
	b=NS9p5tfBAjPNWTEbK1aujwGzld+4IEtvrqol4qrsvxUq2EAGZIMgfuNPigrAv8LKp4nJ
	 80cQKwCuT9E3VGK71iYYtz+FTKSBZcwCdWf+oAoGQyidM0J3PV/tKhg0fHepIPOh9Z8WZ
	 fFMhnCtiu+0I+yYLlF4yiu6qKRnGTiobPoJLvmlJDvR2eqyBmO96xAyGYsuSc9meEfuMt
	 j/HUR+J0Hcf0uT5e0nd4TNZXLJi9i//ZIEYpoYIOmoGsNW4LB7dR0VNig1g1zNVfNMKRQ
	 dexQ2fgniEbeyilhb07eGufDm6TrkMdLEG9clu/x8aFNRjjcCjjq0hI0U1QmL/42jrQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798412057;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:MIME-Version:Content-Transfer-Encoding;
	bh=Ix3hkmuK/REaOOLxfICvitpZT3YcgvkrN3pk/gTR8zA=;
	b=cM0P4E85Im+srARgb6MLYFX/wpiMwPc32JgwZrBqKJXqMoUpsx8NnqcCWQXigmRKKyQh
	 QXmlGXrqETgCCAirW/AehejnqFCI/6MGSaWyPORrpwc4gXW02bBz8ud/wbNCLGUeGxOWV
	 CrxaSRF7ucjn+tGRzybZoYcQB8XzEmFw7xqd7H9pDH4vJHWys8dQgTXSQq+3FfJX4xuOc
	 cQC6tWkCJ/mcaP62mcVXplEx5ki7Kbj5hGOVrYTmG9r363nBMpgfPs+qH+k+7zYupkPPx
	 XpXdlBO/R2PbB/Ek6BJM/hm7WNN0Q9SQQ4ulDCe/Cs+C6rVYL41d7H+5OKmt4EKqAdg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b="NG/MidxP";
	arc=none smtp.remote-ip=74.125.82.171
Received: from mail-dy1-f171.google.com (mail-dy1-f171.google.com [74.125.82.171])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2B859606A31F
	for <linux-crypto@vger.kernel.org>; Sun, 27 Dec 2026 22:54:17 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 2B859606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=NG/MidxP
Received: by mail-dy1-f171.google.com with SMTP id 5a478bee46e88-38d1f92f073so2062122eec.1
        for <linux-crypto@vger.kernel.org>; Sun, 27 Dec 2026 14:54:16 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798412056; x=1799016856; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=Ix3hkmuK/REaOOLxfICvitpZT3YcgvkrN3pk/gTR8zA=;
        b=NG/MidxPJTxL638u1DyBSyNZ2Ka/YVvPQOYWuY2eki/6W5fmLhrWzueYJxNHg+p6UZ
         sbXN6KnNVBhT3iaPGfEJWoNv6mqXLMIdgdPI0Oz/iiWxIb0aQl9Nd1ep1ktZxPK1foL3
         9HvcUNmko5crfmDc3USqJUSbQU/IgGrtDhjqbL2GwXor9MtfBhJ6arOaYCt6DO5vFvql
         RdGCgUcSYg3NEIEMhtzO//qtiOWrIZJ0QEq8dv90bPJwqnfXB/+xtLnjhX20GIvDrz54
         Vb25br6BUewQVChbTWRSgtIZMbQ3knSa1Y+WTTDjBGWWm+8BvQPF3LGhD4m+qHv0xGUu
         gQPQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798412056; x=1799016856;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=Ix3hkmuK/REaOOLxfICvitpZT3YcgvkrN3pk/gTR8zA=;
        b=gJJGCika7pS6O+15AKt0dVCQ2TjKdafLODF1HocWR715huuA4O/k64idWQ+tHxnaea
         5DKQeZh8FyLeQjB0Qz6ltv7mjoBhSrYQUjCeBy6na/0NRD8T/qE8uuQvuoEEIQcxoqcW
         iziD4CxxNrdlulUDrX4giVmueAMUhFuHtVglyFnTo7FllvckITqMtHBdsupbwiQB+9yk
         TsWGcanHdCGjSzGQYBB8JhMJqtgDsWUBoTV/dZm4QL/DIZGhVmQVQgjTn+Zg2lpU9vWh
         Rd6xJY+am48Yi2lgCuTLchaXETK9/W0IL4X9E+9/58oem3YRhNeOWQepsx84s4DlvF33
         oCew==
X-Gm-Message-State: AB4q+uFp9dupwDOm9KI072XhcLyI2UZFTJGCDpulNf/yVAJX7G5qtgeu
	TZ+nVnEBvREcLiMbxjLy3q/Z8StNOMFmbcpVSwwNtydWGAlWqQzMCSnB
X-Gm-Gg: AZFdTZdgDWWYkeBHlc/mjJ1C4b0zS7GeylxZTTuJ8YTUt1ZJ/S2oI7Q6Bh+pmXZ9Ua1
	mO1h/T8AbwFitRE4URZowYbn3ZjXd8Re2wf0xSgifGSslboj/RsdLfSh7HFI8KIBPHgZEzM+al5
	w96xZ+vqIbJdYtPYJwZyioobvZrX7CXIdry3dMIpXayNcIOyK7Yff5zJAvUwr3liVBNPNoyN+P0
	dQGYTjXJ8h4YkGi6+jhW48D5YC03N2Uvg2D1F9eNio9WxrKg0Rj1niJHswrXVpp6iP7rTwxUCdq
	4mfj+ZdDuv60xrwwKd2KxwIIopjUsKA5UJpC2r1O6txhuFGrRKSCNpZNZJr208KAEsMRgrRgECA
	hRfb4YTHZDgSagbAuCQGENeKD/mR0wm78NdXi7lYy+WqUNS2D3k+LzgQLZYExP2mAjpKwEjMKA7
	KR94rdUY2DKw13zhN3HzyYCrTN007IkPIJqvivGF/wZ404w9CsW8fpzR4hp2mplbJVXOhSzzk00
	pYup3lSIbGqYMVEOzg9NiFSi0rKvIn8nnLA0U2h8pLT97QYE1rACw3Y/SGbjT/4OURQe1r+Rg+a
	B5HgQAC/lNwYl4kfEikZ/HFUR6ZQeYUGO/DPaOqD6IF5W1mONMThbCnyNjPK2bE4Wwy8gQ1pnbt
	CuROefmv4ENtvexR8evbKIyAnUISBkVzJU6mIqRiBEWfuhY379lb5WTQSlXPZtZybtZA0Y0vpT+
	EvF+s7JwZyBAz+b7sducL9NeNHXU5Ksufbo4/A4z27jhEIP3w5VMGTrUP4aNM=
X-Received: by 2002:a05:7300:4305:b0:38a:a118:b2bb with SMTP id 5a478bee46e88-38b278ad987mr28144410eec.5.1798412056187;
        Sun, 27 Dec 2026 14:54:16 -0800 (PST)
Received: from ryzen.lan ([2601:644:8000:37f::e34])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-38d38c24cecsm21165178eec.10.2026.12.27.14.54.15
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 27 Dec 2026 14:54:15 -0800 (PST)
From: Rosen Penev <rosenp@gmail.com>
To: Herbert Xu <herbert@gondor.apana.org.au>,
	"David S. Miller" <davem@davemloft.net>,
	James Hsiao <jhsiao@amcc.com>,
	Rosen Penev <rosenp@gmail.com>,
	Christian Lamparter <chunkeey@gmail.com>
Cc: linux-crypto@vger.kernel.org
Subject: [PATCH v5 0/7] crypto: amcc - fixes for the crypto4xx driver
Date: Sun, 27 Dec 2026 14:54:05 -0800
Message-ID: <20261227225412.63191-1-rosenp@gmail.com>
X-Mailer: git-send-email 2.98.0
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

The v4 series was tested on the MX60, built out of tree against an
OpenWrt 6.18.67 kernel with CONFIG_DMA_API_DEBUG and the full crypto
self-tests enabled. The self-tests pass for all six algorithms. A test
module compares the engine against the software implementations, with
random lengths, scatterlist splits and in-place requests. It passed
every run and exercised the backlog and ring-full paths. Reloading the
driver ten times and injecting failures (every fifth destination
mapping, the IRQ, the TRNG, a wrapper allocation, an algorithm
registration) unwind cleanly. There were no DMA API errors and no
mappings left behind. The same tests pass with the follow-up
modernization and cleanup series applied on top.

v5 was tested on the MX60 as well, on an OpenWrt 6.18.68 kernel without
CONFIG_DMA_API_DEBUG, using the same test module and counters around the
DMA map and unmap calls. With every fifth destination mapping failing,
all mappings are released and the source is no longer cleaned a second
time.

An AI coding assistant (Claude Code, Claude Opus 5.5 and 5.6) was used to
find the bugs, write the fixes and the test module, run the tests on the
MX60, and draft the commit messages and this cover letter.

Changes in v5:
- Patch 5: use crypto4xx_unmap() when mapping the destination fails, so
  the source is unmapped with DMA_ATTR_SKIP_CPU_SYNC there too. Explain
  in the commit message why the buffers are mapped before the ring
  checks.
- Link to v4: https://lore.kernel.org/linux-crypto/20261226002723.794376-1-rosenp@gmail.com

Changes in v4:
- Patch 5: always unmap the source with DMA_ATTR_SKIP_CPU_SYNC. The
  engine only reads it, and the non-coherent 4xx DMA ops would otherwise
  clean it from the dcache again on every completion.
- Link to v3: https://lore.kernel.org/linux-crypto/20261213093400.3369899-1-rosenp@gmail.com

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

 drivers/crypto/amcc/crypto4xx_core.c | 246 ++++++++++++++++++---------
 drivers/crypto/amcc/crypto4xx_core.h |  24 ++-
 2 files changed, 183 insertions(+), 87 deletions(-)


base-commit: 33ef9b450225bf0e6d6578849a4491476db4c232
-- 
2.98.0

