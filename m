Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797317809;
	b=BNxcb7YFFHC/mCtJEXh6fXGs87nhBLJD/5Lq0sUKaGQzkKKOFeVRW1ziE8igOfqsROIt
	 PKzQDxZ6vWGT7UazYjqCbNQugXRo8qWS2rqFCh1tkBi6OsTKcZYci5HJij8n90sR0tAAa
	 swIaQaPmRF4QwHVtqOfYmA9liWX87KuYdvQ6Mq604ZUUgUE8axwwTMicRgRvaKlkvDVCk
	 oP6KLqIK8CPAPL3sdYEl7g0MWwt89TT7mJF44B01msEEnOl7RZVVooQ2Gtaghp4XAKqXG
	 0zJ2XjsUREOfKJ3cKY11i+bOqW1k+OR1Eq4LyvLT8uFrv29T/GcD8VLg+jiUsu8lJiQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797317809;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=OC6KCSZvU+7vXAkIshV/gy5cnQOJMocu9gs8paC61dg=;
	b=wcTXCmSX6rT7NkEt2MMS24qXTEXbJ78cOTOKot0ajcJUQlBT2po9TSgdm2lDGaLZETLL
	 6JSjGlecLTj+YEn10yo+N+oPkvKkDT8nvYkaI00hg+frS4WdVdVFw9cpuSO8wQir0gpP7
	 nfGnP9dhqygEOHt4wU9N3aFP0TNG+IWxchFdtelcrwImUwMVmdnAEN2uGa3CmQXiybkYb
	 RDJvOSYoG3STG71N3oU7YW0+WDpJbtSseZ1tirzQCnUzBK2r4pMJmEvpQOMTzDt6gCrzd
	 mU5+NFFwLGHpwPZJ760fKeQ0tFlARRKk9TTmMHd7e5KU9HvlH7Rl09rvOSHLZciuHWQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=eIdaaGHd;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E3729606A31D
	for <linux-crypto@vger.kernel.org>; Tue, 15 Dec 2026 06:56:48 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=eIdaaGHd
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 45C131F00936;
	Tue, 15 Dec 2026 06:56:48 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797317808;
	bh=OC6KCSZvU+7vXAkIshV/gy5cnQOJMocu9gs8paC61dg=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=eIdaaGHdObloF1Ne5lxIL2F8AYMCMZS8hMvkC6SEuPFVvf4p+G/jNnRulpe0kyfmX
	 niWOOHsJPZ0vp/5V13xhv0Qmkl2v0VSbnXPcICJVJbuHpV65xmsQ5gZ2gvahGFynUV
	 xTJ6z9yeAcSNNTBnLP41vAdFmxJIl7ZIPCLOTj6UwmNa6wzm/3sxwG/SB9eTrYI+R9
	 7M51fTLBn+4LQR2WEgJ/OZlOyfBa7IzXQLzadd8zNcppwMaYBBcVLmjPj+I2CL0rxv
	 wkZH8T9LUl7U7QkeGFmAhHbFyvzJZqKWgb9ux7Wv/SfhPb6VGsS113QG/WTc4iDVpr
	 QGV033NAJIp/Q==
Message-ID: <sashiko-outbox-270095@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH] lib/crc: tests: Test longer lengths up to 1 MiB
Reply-To: sashiko-reviews@lists.linux.dev
To: "Eric Biggers" <ebiggers@kernel.org>, linux-crypto@vger.kernel.org
Cc: x86@kernel.org, "Lukas Beckmann" <lbckmnn@mailbox.org>
In-Reply-To: <20261215065020.567530-1-ebiggers@kernel.org>
References: <20261215065020.567530-1-ebiggers@kernel.org>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
X-Mailing-List: linux-crypto@vger.kernel.org
List-Id: <linux-crypto.vger.kernel.org>
List-Post: <mailto:linux-crypto@vger.kernel.org>
List-Help: <mailto:linux-crypto+help@vger.kernel.org>
List-Subscribe: <mailto:linux-crypto+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-crypto+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-crypto+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Date: Tue, 15 Dec 2026 06:56:47 +0000

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Low] lib/crc: crc_test_long() comment and log misstate x86 32 KiB FPU
  chunking
--

commit 69cfa49036751ac99ce6318ae72049086ab17030
Author: Eric Biggers <ebiggers@kernel.org>

lib/crc: tests: Test longer lengths up to 1 MiB

This commit increases the crc_kunit test buffer to 1 MiB, adds
crc_test_long() to test longer lengths incrementally, and adds longer
lengths to crc_benchmark().

> diff --git a/lib/crc/tests/crc_kunit.c b/lib/crc/tests/crc_kunit.c
> index 9428cd9136253..89213eb06aa14 100644
> --- a/lib/crc/tests/crc_kunit.c
> +++ b/lib/crc/tests/crc_kunit.c

[ ... ]

> @@ -190,6 +202,78 @@ static void crc_interrupt_context_test(struct kunit =
*test,

[ ... ]

> +static void crc_test_long(struct kunit *test, const struct crc_variant *=
v)
> +{
> +	/*
> +	 * Lengths around the chunk boundaries of powerpc's 32 KiB MAX_SIZE loop
> +	 * and x86's 32 KiB kernel-mode FPU sections.  x86 doesn't split off a
> +	 * tail of 128 bytes or fewer, or 512 bytes or fewer for crc32c_arch().
> +	 */

[Severity: Low]
Is the description of x86's 32 KiB FPU chunking in this comment and the
commit message accurate?

Both CRC_PCLMUL in lib/crc/x86/crc-pclmul-template.h and crc32c_arch()
in lib/crc/x86/crc32.h process the full length inside a single
kernel_fpu_begin_mask(0) to kernel_fpu_end() section, with no 32 KiB
yielding loop or 128/512-byte tail-splitting rule at this commit.  If
x86 FPU yielding is planned for a follow-up change, it should not be
described here as already present.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261215065020.5675=
30-1-ebiggers@kernel.org?part=3D1
