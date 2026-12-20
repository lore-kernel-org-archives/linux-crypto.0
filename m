Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797729048;
	b=uoALSpWKu098O4miQHca5bB6wN+AJi0G+n8IVpo6wpLTlqCsA7x8mYszx/C+uu8DZpaE
	 aMV4B3a380jVb8IiurPi1H1E31YQlU4Qg+TAU1oCdaIV3dVS3/n47LCrVgbOzFHeg36zS
	 HiiilxWd8l8j5lS6bdV2/KyowEASSErMFAt228fC3lLxFLmOrrsua4lfYDcTTAKT2mq2J
	 TSajW3sPP/m/T1AVb8qn7Un6zvt8QVd/q9xY7diyeJlR2wDyz2aRXqWtUrqWgCgvhSSdN
	 oXwWaJlng2E1uaNkG0uZ43JvIvLV+nod9PjgJtL4rFhmBUF7MICCYaoP8J9+D14zKGQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797729048;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 MIME-Version:Content-Transfer-Encoding;
	bh=oGDFxhYPTEeH/zoUZtZBGwi7sHSZ5OBW6cm9b8WL7Jo=;
	b=b4Q1gU6zOz4YYERFaMY0/hLnMkQuglTkZ0LCk4yNSU2eXM7TXMZcW4aRVdDoQSOqmDb7
	 kr4G8ozbfRVdBbaqL8fg/eSfKmDTaHItXtvN7/Gl4A/g+GveSFTaKIfSo0lrhE+BbH8om
	 Tc6R4hQYo61ZDmFDWKxBbICQ1YzbhbrItdzFb7MkiAUy4SnMrcuL6Cf1QNk+pNUHg2eNL
	 SM2SW/2m3C5nD144Ra8wHtNgtYHXTs1W8wTCOtm2QReP8Sm5F1uIyOXM9MaPWXv2Gff9L
	 FNawA4tNsyB1EG2uQNXej98uGbBnmSl2oqLF8FF2NOnZfKkiMnMjvmyO3scFhjQT3kQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=NYbrxsZd;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with UTF8SMTPS id 2A27F606A32F;
	Sun, 20 Dec 2026 01:10:47 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=NYbrxsZd
Received: by smtp.kernel.org (Postfix) with UTF8SMTPSA id 26CB61F000D9;
	Sun, 20 Dec 2026 01:10:47 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797729047;
	bh=oGDFxhYPTEeH/zoUZtZBGwi7sHSZ5OBW6cm9b8WL7Jo=;
	h=From:To:Cc:Subject:Date;
	b=NYbrxsZd5SHzhHFawnQzAw1XNMJ9CjBFBYaDjWAUphUXnlO9iPD+mIHBk1/XSR5lB
	 Apt8CoMr1df3vEIGJLgEjR5vzinuv8R/RE1jwoy0fUy2yPHc1F510hjLF4phAuZcRP
	 Bo6geRYtPpDf5EX5FA8h39u5I2Hlw0QYVy4+IITaj+G2oYijcL7LDHF5TJN4ww4IVE
	 yWE4UdSmV0TMqAluFDwxi659Bl8FsHEEvDE83sz2kWUPhu3HqwbRLqw+zswZPsyVBo
	 FO8m/thD5QMEmNibnrEeMY/CaNPBPE6XVSQ0mNJQL4sKPSVl3yHbwlHwOIiFve//+T
	 PFnY4vlPPg4rw==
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
	Shrikanth Hegde <sshegde@linux.ibm.com>,
	Stefan Berger <stefanb@linux.vnet.ibm.com>
Subject: [PATCH 00/25] tpm: Refurbish tpm_transmit_cmd()
Date: Sun, 20 Dec 2026 03:10:11 +0200
Message-ID: <20261220011037.1461168-1-jarkko@kernel.org>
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

These are the drivers that anchor these patches together as a whole;

1. In-flight transient kalloc's are bad, unless there is a constrained
   reason to do them.
2. HMAC boilerplate makes the in-kernel TPM code obfuscated, and makes
   in-kernel TPM code unreadable.

BREAKDOWN
=========

01-06  Unsorted bug fixes.
07-08  TIS driver latency optimizations.
09-13  Refurbishment of tpm2-space (/dev/tpmrmX).
14-20  Reducing allocations with a shared chip->buf.
21-22  Migrating TPM 2.0 HMAC boilerplate to tpm_transmit_cmd().
23-25  Adding a new TCG subsystem.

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
Cc: Stefan Berger <stefanb@linux.vnet.ibm.com>

James Bottomley (1):
  tcg: Add hash and HMAC helpers for TCG algorithm identifiers

Jarkko Sakkinen (24):
  tpm: vtpm_proxy: Allow the emulator to retry reads and writes
  tpm: vtpm_proxy: Honor O_NONBLOCK on reads
  tpm: Drain callbacks when cdev registration fails
  tpm: ibmvtpm: Release resources when probe fails
  tpm: Validate the primary before returning its handle
  tpm2-sessions: Reject mismatched response session attributes
  tpm: tpm_tis: Avoid redundant TPM_STS reads after waiting for VALID
  tpm: tpm_tis: Defer the relinquish settling period
  tpm: Look up command attributes once per TPM space command
  tpm: Copy only modified data in tpm2_save_space()
  tpm: Reparent /dev/tpmrmX to chip->dev
  tpm: Simplify TPM2 space setup and /dev/tpmrmX cleanup
  tpm: Allocate work_space only for /dev/tpmrmX
  tpm2-sessions: Resolve handle names before building commands
  tpm: Reuse a per-chip command buffer
  tpm2-sessions: Drop TPM2_NAME_SIZE
  tpm: Use a static parameter body in tpm2_create_primary()
  tpm-buf: Remove sized buffer support
  tpm-buf: Remove buf->handles
  tpm-buf: Make tpm_buf_read*() fallible
  tpm2-sessions: Trim away the out-of-date documentation
  tpm: Do HMAC computation in tpm_transmit_cmd()
  tcg: Move algorithm identifiers to linux/tcg.h
  MAINTAINERS: Add an entry for the TCG headers

 MAINTAINERS                               |  10 +
 drivers/char/tpm/st33zp24/st33zp24.c      |   4 +-
 drivers/char/tpm/tpm-buf.c                | 207 ++----
 drivers/char/tpm/tpm-chip.c               |  52 +-
 drivers/char/tpm/tpm-dev.c                |  11 +
 drivers/char/tpm/tpm-interface.c          |  73 +-
 drivers/char/tpm/tpm-sysfs.c              |  78 +-
 drivers/char/tpm/tpm.h                    |  74 +-
 drivers/char/tpm/tpm1-cmd.c               |  90 +--
 drivers/char/tpm/tpm2-cmd.c               | 357 ++++-----
 drivers/char/tpm/tpm2-sessions.c          | 850 +++++++++-------------
 drivers/char/tpm/tpm2-space.c             | 298 +++-----
 drivers/char/tpm/tpm_ibmvtpm.c            |  51 +-
 drivers/char/tpm/tpm_tis_core.c           |  80 +-
 drivers/char/tpm/tpm_tis_core.h           |   1 +
 drivers/char/tpm/tpm_vtpm_proxy.c         |  66 +-
 drivers/char/tpm/tpmrm-dev.c              |  14 +-
 include/linux/tcg.h                       |  24 +
 include/linux/tcg_hash.h                  | 157 ++++
 include/linux/tpm.h                       |  78 +-
 include/linux/tpm_buf.h                   |  40 +-
 include/linux/tpm_command.h               |  43 +-
 lib/crypto/Kconfig                        |   9 +
 security/integrity/ima/ima_crypto.c       |   4 +-
 security/keys/trusted-keys/trusted_tpm1.c | 138 ++--
 security/keys/trusted-keys/trusted_tpm2.c | 172 ++---
 26 files changed, 1344 insertions(+), 1637 deletions(-)
 create mode 100644 include/linux/tcg.h
 create mode 100644 include/linux/tcg_hash.h


base-commit: 0caf783ff13f7742f816097f9beab830026a5983
--
2.47.3

