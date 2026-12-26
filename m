Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.173
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798244850;
	b=UG79RjK6pAy3xoA+KUvBngB2/CjmxXwtuLcPhsy8dDZz64q1upcgzbSplvmEhIBOtawJ
	 aAnBtkTgtvWAFGiYVkhRLatU2oOLRq6a8rfUyUuXeLjVxF/dsHio+17BACYjprUWx1v5I
	 L7PRfojEOseS7+GfMlXzOgO3wxFFLcKhufcKkm475SHgE43UV+sClwz12DoS6Dyr1Paq+
	 aW6nIbKH1v4YNuvmeCumKF3wry1V+w/EXuJEiGnn3WuTTSvObMDuavCe+hBljHTql+9xj
	 ev+2L6syt+OK/xaLKlMtB7DVs8PIZ1ZTDg5CdU/pLrG6g+GspXJLgQFBFT3LtPH3DWg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798244850;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:MIME-Version:Content-Transfer-Encoding;
	bh=QtEUutW9XkwSnMM+UoesOTbHZZtWF9kb+pau9fpwCzs=;
	b=UTl47Bgod6F5sMjMc9Cjsi3t40Wwi0Ko/qLpJTxezG8gd+5Ez/04YzQkJnLWL3sB6z10
	 h3RtvkJBRAfgG0cUgyY5UP8NDU0zvFq+/y1R1Pk0KIcCOtgWzwignadFnak8OLm5MAYgv
	 WnW5ps0vWi4bXrT0rd45DGYZjo95UfkBbxOc6gfNlBqU0QCgv41ULRhxKaqdbI1jnyYa9
	 yekOzvKrDZp+GV6fammtGokl16T03RMaHJ8A97eV3FSQPem9nab3E5XvdeZgKOU5E5gsQ
	 b+5JoANHQT5WMG8ipq2NdKPwF7/IMHH+K/eojNHQCrTwXggoVW11NXqmX3Jh970Jxjg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=roMCtiZF;
	arc=none smtp.remote-ip=74.125.82.173
Received: from mail-dy1-f173.google.com (mail-dy1-f173.google.com [74.125.82.173])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E5C5A606A31A
	for <linux-crypto@vger.kernel.org>; Sat, 26 Dec 2026 00:27:29 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org E5C5A606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=roMCtiZF
Received: by mail-dy1-f173.google.com with SMTP id 5a478bee46e88-38af265f23cso7948841eec.1
        for <linux-crypto@vger.kernel.org>; Fri, 25 Dec 2026 16:27:29 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798244849; x=1798849649; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=QtEUutW9XkwSnMM+UoesOTbHZZtWF9kb+pau9fpwCzs=;
        b=roMCtiZFwXK2FMq+DYgGj77FCovtLWSnTGKX6XO8TYBic+LrjFO0eG0UIF/DshNHsC
         e0N+o+F0tRV1Y4jMAWmBTMJ5ITLidKaUgsqtEKgIpDvvw/j+8PFiiY8T2cs7XiFGtncG
         CjDA94NAHPhxaGSPPD/PgBF2xPjfmQLp0S71DG+4bnX76fH49Pf7X8Va6eSi60ZLU3Mk
         WyOrrFNdZNVCkOCNlEOw4S5sK7RgvwfjxpiRDdoYa3+CS7gw6K/Cm92dFa0A80/uTUhR
         snh7EXXoRykNnB3nfWXPuVER12dKM5hKtD9cmv46U2VrsGmHgmNem2nlsUho6otzFDbB
         isjA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798244849; x=1798849649;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=QtEUutW9XkwSnMM+UoesOTbHZZtWF9kb+pau9fpwCzs=;
        b=Z0dc8q+hIPJAv2lUQvIwY5k5wc1uEmuSUH4JJYU9oVyo63QJtUQ7lgOqe666beRDj3
         zOMyIJxcNWDLrCAQJxFP1Cy5Zzkv0TpMUu9nvoENsXaS4gmzSWVi5REJZU5JinC0663a
         rlmvZwgFqBV7yOk31hDUaNk0DZGPR4Lc6tj4fUTnCQUBSYk1sUMudS4UQWNG3h3YkukK
         8cCFYa0IxwTd3lXIXNOpbtOGI2CCtuPUuyiQyHzCIh5t+PgKRZLGb+2V6a4Pd+gMQmIr
         xyAS30Zwf3g1SbVoDv8byopOqt7F7tptgWE3Fzflz3xb+AcFGYZYLOSNLtZ2mV7oU1HP
         ODsw==
X-Gm-Message-State: AB4q+uFxggFlsU3/SQLdj4APkqzsqCu9SuRi8e+QVRtNfiA5TuqfZJQw
	8OHd94B/LTBp3k3xHFAMzNVrjhcqMfrGfGdcxgI6jRjMvcqchXylZzP/fnlaKQ==
X-Gm-Gg: AZFdTZdcsgTLTbzwmuYNxJx+gPk5qq0aQhcve6Clrlps8SXKN3bHyzaEiDtAR7uyVyI
	EfKLH8sJPqgtmAUq58fvtl1NgozNl7/NeJ+XP6fea3/0ixqeMMLaJG8li+f6nF+jDBo6+x/3CgP
	tibNHKR18biJxDJ96BdL2Qb5xRLn3Xn4mK5I2g0PfmhWP1ukUXnX4ypmJK8lx/q5NT/cv8nEMW8
	9zOlW4xchoyE304CohPl9SeCcVwEsN8ib2JvQUCLwatHunUH8ARZrWpfxNPTRr3w+rjqcLLHiHX
	b20EiN8CJllSXx8Fo3BT90mVQCFIVVsjxRhBKdIcydVGITWHNFwkA0LMsMAtf2j3SPd5pb/SfTB
	kICmZgm1+2mmVZd8OVnFnw9X3S/88H2sU+RfYQb/NnG3N7/spW3lZ70k7LB/KgjKBfJqW/qhfJ5
	NhP2Ngfc9PqzauH+4F3vZhgmAyzv9XauOCC6MHGThnuLkkjddv9sLM0s7eRboqQCepxmSiFV6GW
	dVqAo2yW6Wr3JtNXXez8FGAiFWj9A38NvEBan5L4Bz90WW4qLdlpRkdz+yezQHGQsRdcmDZMmHA
	KgYVZ4hmJddfW3wOodIGziHDH6+bHEaI+/iJPTINTBVkWZ9lIg+xU4lkyNm0/Yp406OBwfqtCv7
	xGdtCsdC72n1JXeui1R0mUn7go5ExieLw+jY5HYJrnEptbbsRDEDCXBFTpC7yHHfsY8+6PssPzI
	ydu9frmFN0aLuj0OY45IuwwXXr+6ItSpDtENcgDTBPzd/SzY+29S/7ZSMLUyTwnyJr92to1m4WE
	9S+395h
X-Received: by 2002:a05:693c:a8cb:20b0:38d:24ee:596f with SMTP id 5a478bee46e88-38d24ee74bbmr4959650eec.29.1798244848924;
        Fri, 25 Dec 2026 16:27:28 -0800 (PST)
Received: from ryzen.lan ([2601:644:8000:37f::e34])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-38d3c078a3dsm2396755eec.26.2026.12.25.16.27.27
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 25 Dec 2026 16:27:28 -0800 (PST)
From: Rosen Penev <rosenp@gmail.com>
To: Herbert Xu <herbert@gondor.apana.org.au>,
	"David S. Miller" <davem@davemloft.net>,
	James Hsiao <jhsiao@amcc.com>,
	Rosen Penev <rosenp@gmail.com>,
	Christian Lamparter <chunkeey@gmail.com>
Cc: linux-crypto@vger.kernel.org
Subject: [PATCH v4 0/7] crypto: amcc - fixes for the crypto4xx driver
Date: Fri, 25 Dec 2026 16:27:16 -0800
Message-ID: <20261226002723.794376-1-rosenp@gmail.com>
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

This v4 series was tested on the MX60, built out of tree against an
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

An AI coding assistant (Claude Code, Claude Opus 5.5) was used to find
the bugs, write the fixes and the test module, run the tests on the MX60,
and draft the commit messages and this cover letter.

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
2.56.1

