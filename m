Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796628242;
	b=O9GgtmPFsIvtR9L3zl6VDqydrYtoKAVz5CpDSreLRz9WbYfEMB9QD4BFjjreIsH4hGZs
	 Ek+16gPQHun9BQMFCxR1a7yrHeoQlqxqpUnQWUR7QXNfGBK0Eza2aBGYavMgS3/kPll+m
	 pA9Mm+p5TsVcYKZQqD3V+x3FiNUT2JMFUBJvu3M0QBYvVIq83WvG6wug3JIc+yuxam30f
	 fkOTU0oTI2M5IVMn/cTtAkW2vrf6IE8NWV7ZpUsRlHA1M91WDW+vXa3nsB17nRwxx8VBq
	 WQ8sM26WMzwnC99HZJmphgWndgc+mfazlwyADFWQYb4dLqaK7locw2VRfkitpWnTH4w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796628242;
	h=Received:DKIM-Signature:Received:Received:X-ME-Sender:
	 X-ME-Proxy-Cause:X-ME-Proxy:Feedback-ID:Received:X-Mailer:
	 MIME-Version:Date:From:To:Cc:Message-Id:In-Reply-To:References:
	 Subject:Content-Type:Content-Transfer-Encoding;
	bh=nztmcoMUCgVqovu1o/wff6yfxkLgqgF1Uv6ujnV6Y6Q=;
	b=G7IQnyfoCGnixFhhw2kGJlKccV/zrboCvXLsWcvCm/6JRsmw0tctb/VlNaxQ47/TdKrX
	 r3k7kIq9Ju92vbJPQqvU/UtfQdUfKK5sIMuSL652xbNbZbTBq+30QnmIPxH5WAG7YoB0t
	 rpCDC8+sYCizH9HaR9jIE8Q88lEl3qRhQSX0UZeaMoFZy6gL8f80iM8p9s+hKyDq3X5t7
	 /SEmIdRxoAxZsDttjTDYKayyFn2Zfr4P8dgSrpbxa33zgWsW3Z9u3F60PwaLlTpnpw0Wf
	 lCSn81EX1r7ZvnaoMCL3iu7mPvDpqeAefFhROUmJc661RCYsOMEL8OVMaYc6b4emulQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Jta3oO8n;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5260D606A31D
	for <linux-crypto@vger.kernel.org>; Mon,  7 Dec 2026 07:24:02 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Jta3oO8n
Received: by smtp.kernel.org (Postfix) with ESMTPSA id BACEA1F00936;
	Mon,  7 Dec 2026 07:24:01 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796628242;
	bh=nztmcoMUCgVqovu1o/wff6yfxkLgqgF1Uv6ujnV6Y6Q=;
	h=Date:From:To:Cc:In-Reply-To:References:Subject;
	b=Jta3oO8nFlPdVKRnrn7M4p+/uOZuIB7Fe8ru95VkvcLU4fBsLCtlym74V2Tp2BmsC
	 VIF9XqjD49IJBD65o8hRtoLdEfdemW9iLuPZb0S9Gp6VCpyxA4vmAzYe4L6ICj+eTZ
	 7wNQzs4gXUWzdug6MdrIHAGkBEfqZrAntzH/bWtjKUvJ1ayPdCw+Zj5knwP03XcRij
	 lnQ9I37ZMtoo7jZn0rCRqKfPcISVt8vnPcEydQHWvmGsjycrqPSApdD/Y9ET8htf2n
	 tSVdqqfDPVyu7z/tJ0fU/90OSbFo3qa+pK3yJs1aQuvfW0OWMoEz8Ag19E5aNl+UE9
	 Q9AWYD51xhWhQ==
Received: from ams-compute-02.internal (ams-compute-02.internal [10.64.2.62])
	by mailfauth.ams.internal (Postfix) with ESMTP id 19E00198003A;
	Mon,  7 Dec 2026 02:24:00 -0500 (EST)
Received: from ams-imap-11 ([10.64.2.31])
  by ams-compute-02.internal (MEProxy); Mon, 07 Dec 2026 02:24:00 -0500
X-ME-Sender: <xms:Dl8Wa923BbaS37oYWUgiyawRRYhGxWJikOjBHbVFQys7UlKX7wJCfQ>
    <xme:Dl8Wa-6q6qSt4Kh27R40ncVQ4xTj10MIZwRiLufZabBCyZoKBdJ_R1x0FFAoM787n
    E1sS50sWYBuzI54OEHRC-D8G1bbs5BVk-bPNCTohes3K43wxbw6m90>
X-ME-Proxy-Cause: dmFkZTGqotQYOwzpYdWas6P9jnkIgCtzwCPFruKgA8mv2FmGiyqpR0wIL7OIA+4jKhkmuu
    +1Dh2rkJGu5j4hJjvTdUMDPiqmaNmF8wlfwoo33NurFTtJVG8TiaPUFD4rgnK3yDLFR1+Q
    AP4yYtvCjQ8TIWyzVNJQfwydgiaWB9n8BNrItwutC06qriip3xYL6Z36T74jtKqQ18a76Q
    NTzeNGl5UhXQO/iEiKwfDrOgxWfPA8IH0h4c+p9zEFxF5f6ftbldnpyCv17Xq+7NXnEVDD
    0guQ0KwbXOYOqxgE7agZF2n6SK7ZhHuf+Mbg/cC08wnFYKfwjid1dNTkNFcXH8+0lv/PsY
    6YcbV6ZgNCxafSm9s/rptMSjixQSBHQG2bxGzFmVs1sQsg1bpe1JOyD89agUFABY6YTWLk
    S3ugA73reQghvkU1PEyM6ss7cePQZYSmqZmcPzZj2P07xqgb8CPfzSWZOzFw0vRXAqy3WG
    jruLlQqRktVcQImJjsB4Jxq5e5a10O7jq9WLUiWcyq9nYWyDR2tVCCAIdOw/Vfn1louGJN
    uf7LOzTKT9/xqsvVhIVjLP9cLFiMe9ISvweIC3shmVnZ4tyaZWiZtiVWNdk+YzcvSQ5fM2
    sdEMxm0Oor7aFI0APPxzvk0lQaXKOondjTh9IIQWbqazcGx8VBsR0D3sCtwQ
X-ME-Proxy: <xmx:EF8Wa-r4tstbqixi6jx9JqNe2ufaDXHQ_m5u50Yx4xxs9VXl3LmUhg>
    <xmx:EF8Wa6MThm9vXIJsmhS_JCxy885DslphoVOvGDBfLMLE_SpLDyYqBg>
    <xmx:EF8Wa5o8rvRrsMyrwNRBq-cx1trgMxou_Wqy7I0JCI9oggVB-cpO2g>
    <xmx:EF8Wa_f9Tmp5Tck-Qw-J3maMCHU0CGc8GzFqHdB5qY4Fg6wUc3AMSA>
    <xmx:EF8Wa_Rrz9_YOUHo-TA_uBf1eVwVLKWas5rmsDIUG7xDN4RpCFAB6yGX>
Feedback-ID: ice86485a:Fastmail
Received: by mailuser.ams.internal (Postfix, from userid 501)
	id 7DAB9F80093; Mon,  7 Dec 2026 02:23:58 -0500 (EST)
X-Mailer: MessagingEngine.com Webmail Interface
X-Mailing-List: linux-crypto@vger.kernel.org
List-Id: <linux-crypto.vger.kernel.org>
List-Post: <mailto:linux-crypto@vger.kernel.org>
List-Help: <mailto:linux-crypto+help@vger.kernel.org>
List-Subscribe: <mailto:linux-crypto+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-crypto+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-crypto+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Date: Mon, 07 Dec 2026 08:23:37 +0100
From: "Ard Biesheuvel" <ardb@kernel.org>
To: "Eric Biggers" <ebiggers@kernel.org>, linux-crypto@vger.kernel.org
Cc: "Jason A . Donenfeld" <Jason@zx2c4.com>,
 "Herbert Xu" <herbert@gondor.apana.org.au>, x86@kernel.org,
 "Antonio Quartulli" <antonio@mandelbit.com>
Message-Id: <7025c341-5a38-4ec9-ba7d-7aaca21cff7b@app.fastmail.com>
In-Reply-To: <20261129200245.146503-1-ebiggers@kernel.org>
References: <20261129200245.146503-1-ebiggers@kernel.org>
Subject: Re: [PATCH 00/11] Migrate x86_64 AES-GCM code into library
Content-Type: text/plain
Content-Transfer-Encoding: 7bit



On Sun, 29 Nov 2026, at 21:02, Eric Biggers wrote:
> This series is targeting libcrypto-next.  It can also be retrieved from:
>
>     git fetch 
> https://git.kernel.org/pub/scm/linux/kernel/git/ebiggers/linux.git 
> aes-gcm-x86-v1
>
> This series migrates the x86_64 optimized AES-GCM code into lib/crypto/,
> fully optimizing the AES-GCM library functions on x86_64.
>
> (As usual, it also fixes the longstanding issue where the
> architecture-optimized code was disabled by default.  The library always
> enables optimizations, as long as the algorithm is enabled at all.)
>
> It's divided into several parts:
>
> - Patches 1-2 fix a couple existing bugs.
>
> - Patches 3-4 add architecture hooks for one-shot AES-GCM and add a
>   linear fast path to AES-GCM.  These are needed for parity with the
>   existing short message optimizations used in aesni-intel_glue.c.
>
> - Patches 5-7 replace the existing, not very well optimized GHASH and
>   POLYVAL library code with new highly optimized code.  It's roughly
>   based on the GHASH code in the three AES-GCM assembly files, and like
>   the AES-GCM code there are three versions for different CPU feature
>   sets: pclmul, vpclmul+avx2, and vpclmul+avx512.
>
>   This was a prerequisite for migrating the AES-GCM code (since the
>   AES-GCM library uses the GHASH library, including its key format).
>   But I've gone a bit further and unified the GHASH and POLYVAL code as
>   well, with the same assembly macros generating support for both.
>   GHASH and POLYVAL are nearly identical, so this makes a lot of sense.
>
> - Patches 8-10 migrate the x86_64 optimized AES-GCM code into the
>   library, one patch per assembly file.
>
> - Patch 11 deletes the aesni-intel module (which no longer has any
>   functionality left in it) and keeps CRYPTO_AES_NI_INTEL only as a
>   transitional symbol that causes AES-XTS support to be selected.
>
> On long lengths, the KUnit benchmarks of the crypto library code on AMD
> Ryzen 9 9950X (Zen 5) show the following performance improvements:
>
>     GHASH:    1928 MB/s => 39348 MB/s
>     POLYVAL: 10689 MB/s => 39020 MB/s
>     AES-GCM:  1747 MB/s => 26937 MB/s
>
> Patches 5-10 contain more library benchmark results.
>
> AES-GCM crypto_aead performance did not significantly change (except for
> very long associated data lengths without VAES, which got much faster).
> HCTR2 crypto_skcipher performance got faster due to the POLYVAL speedup.
>
> AI disclosure: AI coding tools were used to help write, revise, and
> review this patchset.  But as usual it went through a lot of iterations,
> with extensive manual review and editing (and prompting) to get things
> the way I wanted.
>
> Eric Biggers (11):
>   crypto: aes - Flush dcache in CBC-CTS and XTS linear fast paths
>   lib/crypto: gf128hash: Link libgf128hash before libaes
>   lib/crypto: aes-gcm: Add one-shot AES-GCM arch hooks
>   crypto: aes - Add linear fast path for AES-GCM
>   lib/crypto: x86/gf128hash: Optimize GHASH and POLYVAL with PCLMULQDQ
>     and AVX
>   lib/crypto: x86/gf128hash: Optimize GHASH and POLYVAL with VPCLMULQDQ
>     and AVX2
>   lib/crypto: x86/gf128hash: Optimize GHASH and POLYVAL with VPCLMULQDQ
>     and AVX512
>   lib/crypto: x86/aes-gcm: Migrate AES-NI optimized code into library
>   lib/crypto: x86/aes-gcm: Migrate VAES+AVX2 optimized code into library
>   lib/crypto: x86/aes-gcm: Migrate VAES+AVX512 optimized code into
>     library
>   crypto: x86/aesni-intel - Remove empty module
>

Acked-by: Ard Biesheuvel <ardb@kernel.org>

>  Documentation/filesystems/fscrypt.rst         |   2 -
>  arch/x86/crypto/Kconfig                       |  25 -
>  arch/x86/crypto/Makefile                      |   6 -
>  arch/x86/crypto/aesni-intel_glue.c            | 888 ------------------
>  crypto/Kconfig                                |   9 +
>  crypto/aes.c                                  | 213 ++++-
>  include/crypto/gf128hash.h                    |  48 +-
>  lib/crypto/Kconfig                            |   2 +-
>  lib/crypto/Makefile                           |  64 +-
>  lib/crypto/aes.c                              |  97 +-
>  .../crypto/x86}/aes-gcm-aesni-x86_64.S        | 414 +++-----
>  .../crypto/x86}/aes-gcm-vaes-avx2.S           | 419 ++-------
>  .../crypto/x86}/aes-gcm-vaes-avx512.S         | 374 ++------
>  lib/crypto/x86/aes.h                          | 352 ++++++-
>  lib/crypto/x86/gf128hash-cpu.h                |  54 ++
>  lib/crypto/x86/gf128hash-pclmul.S             | 559 +++++++++++
>  lib/crypto/x86/gf128hash-vpclmul-avx2.S       | 537 +++++++++++
>  lib/crypto/x86/gf128hash-vpclmul-avx512.S     | 516 ++++++++++
>  lib/crypto/x86/gf128hash.h                    | 322 +++++--
>  lib/crypto/x86/ghash-pclmul.S                 | 127 ---
>  lib/crypto/x86/polyval-pclmul-avx.S           | 319 -------
>  21 files changed, 2933 insertions(+), 2414 deletions(-)
>  delete mode 100644 arch/x86/crypto/aesni-intel_glue.c
>  rename {arch/x86/crypto => lib/crypto/x86}/aes-gcm-aesni-x86_64.S (75%)
>  rename {arch/x86/crypto => lib/crypto/x86}/aes-gcm-vaes-avx2.S (69%)
>  rename {arch/x86/crypto => lib/crypto/x86}/aes-gcm-vaes-avx512.S (74%)
>  create mode 100644 lib/crypto/x86/gf128hash-cpu.h
>  create mode 100644 lib/crypto/x86/gf128hash-pclmul.S
>  create mode 100644 lib/crypto/x86/gf128hash-vpclmul-avx2.S
>  create mode 100644 lib/crypto/x86/gf128hash-vpclmul-avx512.S
>  delete mode 100644 lib/crypto/x86/ghash-pclmul.S
>  delete mode 100644 lib/crypto/x86/polyval-pclmul-avx.S
>
>
> base-commit: 7845a3cc6e006f849ff882737afbd46584168eac
> -- 
> 2.56.1
