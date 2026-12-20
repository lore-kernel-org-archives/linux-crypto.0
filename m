Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797798668;
	b=lvv7EJ/BcwVFNsTusqiveICmoo8tM7HP+7/oJbVwkiUhbssxotcqD2uSuIPnhuQAssVq
	 uzSqKIx4dCnTTCoalm1WHbfcJbGdoaKB3niH+SIIVuDoX30nOtEJh3Z2qN1wjk1Zh+GfI
	 MucF/D1KQUBYIm0s/cOnezAx9DE05TIxb0jXsZKePaQS1JxLxlXzv5n+VAabaUJmW73QS
	 x7+9bbPs/AWA9CvvDcF8R5eDKCn4mzHKXcm/5fGjKWpP8z2npoOKNQQoSWgJPJ9Qkl6/M
	 hxxapI6iv9ODpsw5CeFJgokSm3qgKbJUkYsDtcKh+B+eAKtSWWC8fu1shiS4GH8w4SQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797798668;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 MIME-Version:Content-Type:Content-Disposition;
	bh=CfioVC73L72cITt0LQ9JCDgED2HOyw5Edh81jwrIiog=;
	b=TegzPfmvN25TfMKlLSUBI6fup82Nent3kImx1vNMNczf7G9M7axWl4Lti2xh91cu0lDX
	 WAcNXxDlUi7WgwghsajWppTT7r1ddDOKp4l3yFAca3NfDCt8V4TP5DaD5igSiWmRwlKCB
	 DkfioPSN6TXAwTDcmbya480embN5sHEUPB9qmKsK12iqBAHbBatti/LJwob5Vh7SToqEd
	 L8zAwgrR1aWzkhQ0sBK9dhNTaKAV7MfDOJulaQCLPBzN/+miWZynTG70B0hR4HKXQ1W5r
	 EHrzw6e9pjMvlUwZGl4Q2Dm1O3Ucb1bw5NYZ3b7sYkW7Svab1cTM1jGegYk123kA5cg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=MjuSVfti;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7917E606A31A;
	Sun, 20 Dec 2026 20:31:08 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=MjuSVfti
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 3EE8B1F000D9;
	Sun, 20 Dec 2026 20:31:07 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797798668;
	bh=CfioVC73L72cITt0LQ9JCDgED2HOyw5Edh81jwrIiog=;
	h=Date:From:To:Cc:Subject;
	b=MjuSVftisBUHCXDri/7YcLCnD1wSG8ajWU6q3yOcxh7JCJkzzMZ5SUGLigXIqbInV
	 dlEWoFFJo6epS/Gr0ES6pecEGYWUGjLris9CyfkLzvUXyf/7fIbaAUPdo9SJ8Qgm6t
	 GXeVHkqZixSSTkyGhFA3EWgIJF4Eqayf5XNgtuweKMgezZJzlbyIsiDiYLr6TKF85J
	 74sG4nw19tSdN7Mmpi/oYOHDqV9bspqvPOQ9jKQUrAkr5MwhIRWFomr71aICN7rqwr
	 xkiOPalfVdHvVCT3GrCfBHhhiOpouZ11SlIsFG/X8ur8+IVDkfDVF+BGodXX3xDI+F
	 R2oXqSnzTZIfw==
Date: Sun, 20 Dec 2026 12:31:04 -0800
From: Eric Biggers <ebiggers@kernel.org>
To: Linus Torvalds <torvalds@linux-foundation.org>
Cc: linux-crypto@vger.kernel.org, linux-kernel@vger.kernel.org,
	Ard Biesheuvel <ardb@kernel.org>,
	Emanuele Rocca <emanuele.rocca@arm.com>,
	Lukas Beckmann <lbckmnn@mailbox.org>,
	Shreesh Adiga <16567adigashreesh@gmail.com>,
	Vedant Dave <vedantdave354@gmail.com>
Subject: [GIT PULL] CRC updates for 7.5
Message-ID: <20261220203104.GC9722@quark>
X-Mailing-List: linux-crypto@vger.kernel.org
List-Id: <linux-crypto.vger.kernel.org>
List-Post: <mailto:linux-crypto@vger.kernel.org>
List-Help: <mailto:linux-crypto+help@vger.kernel.org>
List-Subscribe: <mailto:linux-crypto+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-crypto+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-crypto+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline

The following changes since commit fe6ff8d5d675c01793b9f051d16055dd4aa75244:

  Linux 7.4-rc5 (2026-11-29 14:20:14 -0800)

are available in the Git repository at:

  https://git.kernel.org/pub/scm/linux/kernel/git/ebiggers/linux.git tags/crc-for-linus

for you to fetch changes up to 966e6c049ab23652786b849afde92984fc90d3ae:

  lib/crc: tests: Test longer lengths up to 1 MiB (2026-12-16 11:45:42 -0800)

----------------------------------------------------------------

Updates to the kernel's cyclic redundancy check code:

- Optimize CRC64-NVME with 4-way folding on arm and arm64

- Optimize Barrett reduction in CRC-T10DIF on arm and arm64

- Opt out of initializing MXCSR and 387 state on x86

- Yield the kernel-mode FPU section occasionally on x86

- Make crc_kunit test lengths up to 1 MiB instead of just 16 KiB

----------------------------------------------------------------
Emanuele Rocca (1):
      lib/crc: arm64: use .arch_extension to enable CRC and crypto

Eric Biggers (3):
      lib/crc: x86: Opt out of initializing MXCSR and 387 state
      lib/crc: x86: Yield kernel-mode FPU section occasionally
      lib/crc: tests: Test longer lengths up to 1 MiB

Shreesh Adiga (3):
      lib/crc: Add 4-way folding in NEON crc64_nvme implementation
      lib/crc: arm64: Add NEON PMULL+EOR3 crc64_nvme implementation
      lib/crc: Improve Barrett reduction for arm and arm64 CRC-T10DIF

Vedant Dave (1):
      lib/crc: Fix kernel-doc for crc32init_le_generic

 lib/crc/arm/crc-t10dif-core.S     |  46 +++++-------
 lib/crc/arm/crc64-neon.h          |  16 +++++
 lib/crc/arm/crc64.h               |   4 +-
 lib/crc/arm64/crc-t10dif-core.S   |  54 ++++++---------
 lib/crc/arm64/crc32-core.S        |   3 +-
 lib/crc/arm64/crc64-neon.h        |  49 +++++++++++--
 lib/crc/arm64/crc64.h             |  42 +++++++++--
 lib/crc/crc64-neon.c              | 142 +++++++++++++++++++++++++++++++++++---
 lib/crc/gen_crc32table.c          |   4 +-
 lib/crc/tests/crc_kunit.c         | 106 ++++++++++++++++++++++++----
 lib/crc/x86/crc-pclmul-template.h |  44 ++++++++----
 lib/crc/x86/crc32.h               |  31 +++++++--
 12 files changed, 420 insertions(+), 121 deletions(-)
