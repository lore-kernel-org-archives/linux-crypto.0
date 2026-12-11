Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.216.52
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797029356;
	b=WxztX1qT+vf/lQdKVEPgobsvPA+boNyvEnf2s9DwHyZVapaFfVZuvctpLzIw/EDazZSa
	 ETeCJgarnDuANajaUWnXrkzZ1h4X3+dFH6URA99L8euT4oZ6ODj8rAvHB9JtwUUH1HFUJ
	 Ejm5AIlSlpphbZCN/N7PlVpQw47TQJhzYIgqZl6ujAarBbgRsYDXqQvfIaluzFaZv4ZHF
	 qpDkFI+yx3M1RrCJ5+lftqrGbgumkeh05mf5uLaDwyPHPEoFsqDH97HbHXNsPQ3zhs+8h
	 GNZEicgbLEpgDivW0fPfTQBNJlTmnmee9GORtIzM8SwVRKw4gdRnyeVW48kwP77CKFw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797029356;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:MIME-Version:Content-Transfer-Encoding;
	bh=lUVm0a5qmfPCUhPQ9YJCl19bXaA47tOZFCwFilkuVJA=;
	b=37CIW6OP06VZXdbhn177vr3qHL7SYWGIysNW3AxIYcvwlkofUEVXVAJMmWXQ8Zwlg4GV
	 SB7zKhWCxWpKvoWBD2gzTdTMQZ78jbVPYHPOaWVCcVLkxq52+lycnuJnmoE0AbuB3mo1g
	 dpq1VZqVfDUSLwzeFXPN2Dvb/L2OdtPpWSMo2brWGAULUU/JC98YfnkpxgJ8Wco654paM
	 M+0PM5uYremxtkiyJdRwGL/NL9oYjd9r3YXjiTkPOPqDzsJ+oURL8ZvwpgH3RubEf+bso
	 moegnAeY9hARKe9l5v05hlHV5w4xYmJPd52TZRsCIkT7mCwae3WGrLqIJwHr8jLYExA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=BdcsrNzF;
	arc=none smtp.remote-ip=209.85.216.52
Received: from mail-pj1-f52.google.com (mail-pj1-f52.google.com [209.85.216.52])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6688A606A69B
	for <linux-crypto@vger.kernel.org>; Fri, 11 Dec 2026 22:49:16 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 6688A606A69B
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=BdcsrNzF
Received: by mail-pj1-f52.google.com with SMTP id 98e67ed59e1d1-3b567ae3c66so692226a91.0
        for <linux-crypto@vger.kernel.org>; Fri, 11 Dec 2026 14:49:16 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797029356; x=1797634156; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=lUVm0a5qmfPCUhPQ9YJCl19bXaA47tOZFCwFilkuVJA=;
        b=BdcsrNzFx2OqNozl400g7tS6HEb0WoSGhQvpBDwCzcB4dKSS8ZwnRh34I4r0Bd48BX
         E7e6b7YNaMeU0oPeHggC8PyAFf/vRDDOwj879D9dyR7wnhcKiI0YQbCufQnWbrMJ+jgn
         qYj1+oo+lda97E0svOe2F3TRMVPmmxEWmIIM+Sn2knpmATnsJkFMgzn93orEXUp2BFZ/
         byBOK90GxF8HZOyi7UNUKRKFxZ48fiefSc1HtZjn4hUE2Wxh9h4/PljmlAEXF0415qcQ
         gKs76yi0MvHrgp1hlkGfEnMHvEJwi2P6gDb4ICREGLI6oANC3RwIfCrFFOUFthbzq4kt
         nreA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797029356; x=1797634156;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=lUVm0a5qmfPCUhPQ9YJCl19bXaA47tOZFCwFilkuVJA=;
        b=dQDWyNl8pBeLnNAkM2w4rXTNkC21SzyJ9t5rK7q2Nur/F2mnwltBB0zCqwBS1RY3VL
         l9wsABcKjb2MlWNoNDfeRzQ8BcltkCRWlIBKCwI3Wx236IbAMHcXW5J/J0eRmmRtLpDl
         WS0vPWhbBrza4tdSqHAu9PWp1KVbt5moSOIG5IeNwlg7MWpq/184r1Uwj9CUgTDaLPr9
         v9H6/6NZUu6OIARU4fBrVDvZGIaulVdb5x16r1fkbmnLdJbO2ObG8LZ1S85kk/xkqvG+
         efiOVo5oLq0zn8JcXoZAtn4pGxh5qVTwPub5VCiF4Soe4Spi6FuCNd2PK5oSOpQxu3eo
         ehwA==
X-Gm-Message-State: AB4q+uE9RT6Y3R3tSStHo8FG6q+s52a4LtsnTOHbZzz0oaxus+i/FskT
	R5luNGleBvGzQBBkT0aH+Ks01hu+u3hOmmybEyHEAnXQY9o8qgFUssX+
X-Gm-Gg: AZFdTZfg5Pzvk8PWu8KgGj30UeJG35YYY5Y6Dp2fQ3ZJIRIxgQZqFiNIRyLFSyZQpri
	/s8cQUDODrmRW49t58LkKW1lc05H0MKPId86tnLkoll+R96gkIdwxtHEAAU/InUqNrq2xrzBljn
	Hhi8qatcJ4Zk4Kvk84br8LmHDKma/Ge4yToJgt4pJoQxJKAyzoJEmZkak0qA8hRcghH+XGI7ZkO
	Wj9fik6eAwfRomIP+TVRTmL+evEDZabGSk6oWAIxr/0EapT1ijLs/zkYQi6YQa3MRwMrp0KlPDB
	wVl5ruo++bGiJoRp+3ZITTQZKhEit5P1ipcZJcdllxIAH2GqwBKimu29rurKtFCu0wKNpS7Kb56
	hDcpL07W43ie188zObg4zahu+bnuL+UqvtpFyFBo/kqYW1/Y1Sg5ibALvP6kLaopLoQfchj1vSE
	HgrFAqq1XqDRrI+gdGC2/buRkjP7K0V6I+fZPPUiYJfcHbMd/0xpTmv2xrJ6C1NY3AbH8W+QWDg
	e1nvHAzT3ar+3lKjTm8yqhXs2eqNAcdwThFI7QgvkWV3/MPoyPV41DLbPw/lf51s7cGTQ9P/FnV
	BY+3tPZ+ZmdeYhdqe0SWwx6hxaj5/irDT4p/vR7Osg98BrRW1jvQtlVeuP93T5HkniWtJV0fhcQ
	tXxaNtX1vCvK57vzesPZFtbJYdh/ZKl12nsFnP0tQ23bN/FMVHBZd/rA8hXNBoXTBT/wGGt7v+7
	dJE2mD7DpXlkC7m6HR31wVBWtDHkJOicvRhkCdTIueq+6hLp5FAXeg+bqEHwg=
X-Received: by 2002:a17:90b:1a87:b0:3b4:52b:4dd with SMTP id 98e67ed59e1d1-3b8ba810b2emr3575406a91.65.1797029355657;
        Fri, 11 Dec 2026 14:49:15 -0800 (PST)
Received: from ryzen.lan ([2601:644:8000:37f::e34])
        by smtp.gmail.com with ESMTPSA id d2e1a72fcca58-8e7f28459efsm2613109b3a.52.2026.12.11.14.49.14
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 11 Dec 2026 14:49:15 -0800 (PST)
From: Rosen Penev <rosenp@gmail.com>
To: Herbert Xu <herbert@gondor.apana.org.au>,
	"David S. Miller" <davem@davemloft.net>,
	James Hsiao <jhsiao@amcc.com>,
	Rosen Penev <rosenp@gmail.com>,
	Christian Lamparter <chunkeey@gmail.com>
Cc: linux-crypto@vger.kernel.org
Subject: [PATCH v2 0/7] crypto: amcc - fixes for the crypto4xx driver
Date: Fri, 11 Dec 2026 14:48:52 -0800
Message-ID: <20261211224859.570943-1-rosenp@gmail.com>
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
compile-tested. The v2 change to patch 1 was compile-tested only.

An AI coding assistant (Claude Code, Claude Opus 5.5) was used to find
the bugs, write the fixes and the test module, run the tests on the MX60,
and draft the commit messages and this cover letter.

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

 drivers/crypto/amcc/crypto4xx_core.c | 233 +++++++++++++++++----------
 drivers/crypto/amcc/crypto4xx_core.h |  24 ++-
 2 files changed, 172 insertions(+), 85 deletions(-)


base-commit: 33ef9b450225bf0e6d6578849a4491476db4c232
-- 
2.56.1

