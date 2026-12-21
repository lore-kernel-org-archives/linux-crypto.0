Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797838728;
	b=xnV/kTZoQj2Ikai5yc7h1cgTAaPzK/nV5EPHF6/wWWmfact2OLNMrvUgGn8K8POiVCcR
	 HCQqQrXNgQytlk7mR6s2lWzkAzvD7lvh98jCVuatsIZDCq/Sk2zUke9vJNOzwH+uapSoA
	 75oXnsk8Dd+KobKQtIf7Wy7K2If6yYkCGmE5K3yFLoNW26izhmB1NKk/GZm8S4NJnD5tz
	 MCu3oYVZ6h4Bmbb6paOsej0gJ8e279uPTd13HIfwUVYxy91gejCB2G8aXaNOwYGMkwWNT
	 wqrSJ9QfcdQVG1xqbrVPZ63U1njofkw5mQJ5XMxGNCDuDZdLAbQ8xUy8Nx19zPSNGqw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797838728;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 MIME-Version:Content-Transfer-Encoding;
	bh=nSm0QivWUX2CuJqy6D84VDxvYFViDZXp7ucyhp1OzQU=;
	b=IKf64/l6oLV0XFWFVq4682LRR+1mGUk3S2kPuhKcGNNiYfrg8UwIF24ramSMvNVOFT6N
	 hCCTo5HwGeWJtRMuCn7iQlR9Kna6qynF85KJUPpVZH5FRVc+EQj3jiiUo8amkRuEOX9+d
	 dy3nWOIpWlvf/dyet9L7bRCjjNVVF+y48MH05EoXyVkQTO7Ib8PEuDntpBdjz07OHDrCP
	 J6tIKqCbW/7FE3XY7UkbpF7r2ff0ChRoOs6tx2k4S9Iep0Vc+ts3PjskkTWsqQwLr0F9C
	 hImh3eOvUagDKOUUXnNmXIC3xOukZAmfTi8iZ27AORZdVFORt0XVlY393NLrwqR7cew==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=WUBV8bTD;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with UTF8SMTPS id 3A053606A31A;
	Mon, 21 Dec 2026 07:38:47 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=WUBV8bTD
Received: by smtp.kernel.org (Postfix) with UTF8SMTPSA id 3B86E1F000D9;
	Mon, 21 Dec 2026 07:38:47 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797838727;
	bh=nSm0QivWUX2CuJqy6D84VDxvYFViDZXp7ucyhp1OzQU=;
	h=From:To:Cc:Subject:Date;
	b=WUBV8bTDMmOMbKEt53pnRznkXzPUxD6fQYkMt69LyZHlyEV8ARwq5YWX3sfo5ZSv1
	 U3qIPl4NwkXLgyYIOPWXQ2LHAnqtgwE44IoGJx8ijU1voxpFi7y32wiE1Dx/gLsklp
	 zTw2s7FApbRhnDv1Hr9xDrDleD/hHalX+j6LmY4AkpmKJltQq0D4MDUCeLuDdiLxb4
	 Cqufph+CD7QhkJrtka3qRmBQRCQzu3+2gz8MeIc9wXKtSQ71+SasNIyzqznlJI23fQ
	 DZZAu6ahLiOpaUERnJ4xtjEfzeC2uij+XLbT4PbbtFvBl2IhwdKxsH3nptMI/oW9Rg
	 TiRveaLV22CAw==
From: Jarkko Sakkinen <jarkko@kernel.org>
To: linux-integrity@vger.kernel.org
Cc: Jarkko Sakkinen <jarkko@kernel.org>,
	keyrings@vger.kernel.org,
	linux-crypto@vger.kernel.org,
	linux-hardening@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	linuxppc-dev@lists.ozlabs.org,
	linux-security-module@vger.kernel.org,
	Ard Biesheuvel <ardb@kernel.org>,
	"Christophe Leroy (CS GROUP)" <chleroy@kernel.org>,
	David Howells <dhowells@redhat.com>,
	Dmitry Kasatkin <dmitry.kasatkin@gmail.com>,
	Eric Biggers <ebiggers@kernel.org>,
	Eric Snowberg <eric.snowberg@oracle.com>,
	"Gustavo A. R. Silva" <gustavoars@kernel.org>,
	James Bottomley <James.Bottomley@HansenPartnership.com>,
	James Morris <jmorris@namei.org>,
	Jasob Gunthorpe <jason.gunthorpe@obsidianresearch.com>,
	"Jason A. Donenfeld" <Jason@zx2c4.com>,
	Jason Gunthorpe <jgg@ziepe.ca>,
	Kees Cook <kees@kernel.org>,
	Madhavan Srinivasan <maddy@linux.ibm.com>,
	Michael Ellerman <mpe@ellerman.id.au>,
	Mimi Zohar <zohar@linux.ibm.com>,
	Nicholas Piggin <npiggin@gmail.com>,
	Paul Moore <paul@paul-moore.com>,
	"Ritesh Harjani (IBM)" <ritesh.list@gmail.com>,
	Roberto Sassu <roberto.sassu@huawei.com>,
	"Serge E. Hallyn" <serge@hallyn.com>,
	Shrikanth Hegde <sshegde@linux.ibm.com>
Subject: [PATCH v4 00/17] tpm: Refurbish tpm_transmit_cmd()
Date: Mon, 21 Dec 2026 09:38:23 +0200
Message-ID: <20261221073841.3407880-1-jarkko@kernel.org>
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

OVERVIEW
========

Two things motivated this series:

1. A failed 8 KiB allocation can cause the driver to skip TPM2_Shutdown
   or leave a context loaded. Reuse one command buffer per chip instead
   of allocating one for each command.
2. HMAC boilerplate obscures the TPM commands in five callers. Compute
   the command HMAC and verify the response HMAC in tpm_transmit_cmd().

BREAKDOWN
=========

01-02  Skip missing sessions and fix cleanup on TPM2 space errors.
03-07  Simplify TPM2 space management for /dev/tpmrmX.
08-13  Reuse chip->buf across commands.
14     Move TPM 2.0 HMAC handling to tpm_transmit_cmd().
15-17  Add TCG algorithm identifiers and hash and HMAC helpers.

CHANGES
=======

v4:
- Split the missing-session and duplicate-flush fixes out of the
  copy avoidance patch. Add Fixes and stable tags to both.
- On a session handle mismatch, keep the original handle in the
  cleanup table and flush the returned handle only if untracked.

v3:
- Split out the vTPM proxy patches [1] and the bug fixes and TIS
  optimizations [2].
- Drop the changes to tpm_buf_read*() and the tpm2-sessions.c
  documentation.
- Count each command handle as four bytes, not sixteen. Use unaligned
  accesses when mapping handles.
- Skip the saved context of a missing session before loading the next
  one. Avoid flushing the same handles twice on error.
- Allocate both 16 KiB buffers of a TPM space with one kvzalloc_obj().
- Provide a stub for tpm2_read_public() when CONFIG_TCG_TPM2_HMAC=n.
- Correct the commit message for "tpm2-sessions: Drop TPM2_NAME_SIZE".
- Check session and parameter lengths before computing the HMAC or
  encrypting or decrypting a parameter.

v2:
- Use atomic bit operations for the vTPM proxy state flags. Pair
  lockless reads of the request and response lengths with WRITE_ONCE().
- Include <linux/bits.h> in <linux/tpm_command.h> for BIT() and GENMASK().
- Clarify in the commit message that only the /dev/tpmrmX cdev changes
  parent. The sysfs hierarchy stays the same.
- Keep buf->capacity so that the first handle after the 10-byte TPM
  header stays aligned on a four-byte boundary. Check this at build time.
- Validate the size of the authorization area before appending another
  session. Reject invalid command buffers before transmission.
- Fix the spelling of TCG_ALG_ECDSA in the commit message.

REFERENCES
==========

[1] [PATCH v3 0/8] tpm: Refurbish the vTPM proxy driver
    https://lore.kernel.org/r/20261220174406.2545901-1-jarkko@kernel.org/
[2] [PATCH 0/7] tpm: Unsorted collection of bug fixes
    https://lore.kernel.org/r/20261221061422.2218551-1-jarkko@kernel.org/

VERSIONS
========

[v3] https://lore.kernel.org/r/20261221065150.3010904-1-jarkko@kernel.org/
[v2] https://lore.kernel.org/r/20261220023749.2382873-1-jarkko@kernel.org/
[v1] https://lore.kernel.org/r/20261220011037.1461168-1-jarkko@kernel.org/

Cc: keyrings@vger.kernel.org
Cc: linux-crypto@vger.kernel.org
Cc: linux-hardening@vger.kernel.org
Cc: linux-integrity@vger.kernel.org
Cc: linux-kernel@vger.kernel.org
Cc: linuxppc-dev@lists.ozlabs.org
Cc: linux-security-module@vger.kernel.org
Cc: Ard Biesheuvel <ardb@kernel.org>
Cc: "Christophe Leroy (CS GROUP)" <chleroy@kernel.org>
Cc: David Howells <dhowells@redhat.com>
Cc: Dmitry Kasatkin <dmitry.kasatkin@gmail.com>
Cc: Eric Biggers <ebiggers@kernel.org>
Cc: Eric Snowberg <eric.snowberg@oracle.com>
Cc: "Gustavo A. R. Silva" <gustavoars@kernel.org>
Cc: James Bottomley <James.Bottomley@HansenPartnership.com>
Cc: James Morris <jmorris@namei.org>
Cc: Jasob Gunthorpe <jason.gunthorpe@obsidianresearch.com>
Cc: "Jason A. Donenfeld" <Jason@zx2c4.com>
Cc: Jason Gunthorpe <jgg@ziepe.ca>
Cc: Kees Cook <kees@kernel.org>
Cc: Madhavan Srinivasan <maddy@linux.ibm.com>
Cc: Michael Ellerman <mpe@ellerman.id.au>
Cc: Mimi Zohar <zohar@linux.ibm.com>
Cc: Nicholas Piggin <npiggin@gmail.com>
Cc: Paul Moore <paul@paul-moore.com>
Cc: "Ritesh Harjani (IBM)" <ritesh.list@gmail.com>
Cc: Roberto Sassu <roberto.sassu@huawei.com>
Cc: "Serge E. Hallyn" <serge@hallyn.com>
Cc: Shrikanth Hegde <sshegde@linux.ibm.com>

James Bottomley (1):
  tcg: Add hash and HMAC helpers for TCG algorithm identifiers

Jarkko Sakkinen (16):
  tpm: Skip missing sessions when loading a TPM space
  tpm: Flush each handle once on TPM space errors
  tpm: Look up command attributes once per TPM space command
  tpm: Copy only modified data in tpm2_save_space()
  tpm: Make chip->dev the parent of the /dev/tpmrmX cdev
  tpm: Simplify TPM2 space setup and /dev/tpmrmX cleanup
  tpm: Allocate work_space only for /dev/tpmrmX
  tpm2-sessions: Resolve handle names before building commands
  tpm: Reuse a per-chip command buffer
  tpm2-sessions: Drop TPM2_NAME_SIZE
  tpm: Use a static parameter body in tpm2_create_primary()
  tpm-buf: Remove sized buffer support
  tpm-buf: Remove buf->handles
  tpm: Do HMAC computation in tpm_transmit_cmd()
  tcg: Move algorithm identifiers to linux/tcg.h
  MAINTAINERS: Add an entry for the TCG headers

 MAINTAINERS                               |  10 +
 drivers/char/tpm/st33zp24/st33zp24.c      |   4 +-
 drivers/char/tpm/tpm-buf.c                | 136 +----
 drivers/char/tpm/tpm-chip.c               |  47 +-
 drivers/char/tpm/tpm-dev.c                |  11 +
 drivers/char/tpm/tpm-interface.c          |  73 ++-
 drivers/char/tpm/tpm-sysfs.c              |  78 ++-
 drivers/char/tpm/tpm.h                    |  45 +-
 drivers/char/tpm/tpm1-cmd.c               |  90 ++--
 drivers/char/tpm/tpm2-cmd.c               | 357 +++++---------
 drivers/char/tpm/tpm2-sessions.c          | 574 +++++++++-------------
 drivers/char/tpm/tpm2-space.c             | 485 +++++++-----------
 drivers/char/tpm/tpm_tis_core.c           |  17 +-
 drivers/char/tpm/tpm_vtpm_proxy.c         |  17 +-
 drivers/char/tpm/tpmrm-dev.c              |  14 +-
 include/linux/tcg.h                       |  24 +
 include/linux/tcg_hash.h                  | 157 ++++++
 include/linux/tpm.h                       |  88 ++--
 include/linux/tpm_buf.h                   |  37 +-
 include/linux/tpm_command.h               |  44 +-
 lib/crypto/Kconfig                        |   9 +
 security/integrity/ima/ima_crypto.c       |   4 +-
 security/keys/trusted-keys/trusted_tpm1.c | 138 +++---
 security/keys/trusted-keys/trusted_tpm2.c | 162 +++---
 24 files changed, 1144 insertions(+), 1477 deletions(-)
 create mode 100644 include/linux/tcg.h
 create mode 100644 include/linux/tcg_hash.h


base-commit: 1c7085b7b1c1af7a491a7c8275f02acb853e4045
--
2.47.3

