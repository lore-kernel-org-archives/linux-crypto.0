Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797729127;
	b=w8Vr0GcH4ODQ6Apr0FWZgCAj1vK5H2nHhzxbB+IZ6Oa4UbTL0jLYE39QJ9XiS62e7FoN
	 lOCjIWp6p8pT/mhSRY5ZJ/Me+fH0sZg9DWAoU9KGz8t8B6+YmYU+Tqk/aX2KtHs/Ioy2s
	 cCWTenUi/Pcutwseo5pL//45gJ+KO2qKVseTOAYVEGC21I9/khvRbfHO1otBIxV3fuCK8
	 kFIKxYVjeboR+X1FIS98QBAbnP/kv+AoxHLyXD6IZqsUWjL/Qzzv6NOSor9dA/NEMAtaY
	 2sair75btaMcuKHFSQH3DhvCvVq1zBP8SCfvJp0qgltn8RBg+P4NECE1sBBiHpRkkRg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797729127;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Transfer-Encoding;
	bh=7+5Kmc6pjVKMX8kqgo6djzs+WexnQ+C1ZzNHt2i1BqI=;
	b=V+nVxS3lX8teXMmEmkOewW7sKI5IW9cCQ9k6UxZbuKrPrfiLlGanKyLObmr1PEUeUSij
	 bJFqHJCkmuWarURasBm/jleBItQrcsa6B/oWzydygCR9syc6XLZmNYwKW1tAKdnfmxWYb
	 AFy+jnSj/IZKbpnWlmtAq5ioTvZpdTL7wP0Ob+q4lbFqg7Pi+pATKRn4Gz+SQvbWffRue
	 6bm3nYXl8r+b756OCIwc9GIzsNwHi8g/QbIauxrwrtNtNXcoy0mkntk2B/LxuzshuvT9K
	 UMKxUxEfxgwbCH4W+gOPfIFEhiuuft2HE+bkCZisebZhUqc2jz3md/kyMComkkQJRnA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b="GTZHRB/e";
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with UTF8SMTPS id 046D9606A682;
	Sun, 20 Dec 2026 01:12:07 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=GTZHRB/e
Received: by smtp.kernel.org (Postfix) with UTF8SMTPSA id 52B661F008B5;
	Sun, 20 Dec 2026 01:12:06 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797729126;
	bh=7+5Kmc6pjVKMX8kqgo6djzs+WexnQ+C1ZzNHt2i1BqI=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=GTZHRB/e/MFOjQyouQC6P4A7kwwE6UNW7nphr1YQLdrBXJ9AYvNXiLy1mzPiPA0rf
	 A4xSZybqizTtspEaCvMuJ45FMC1Dvpu7FqiFlON38VHPSmob3AcNhuctLIxlR6MboD
	 WcoP6kf56rOSp+f/KpACyRxqt9qvlkbp3SWOlwedpXpsubrNMaOxPWGNVN3nVd84mS
	 tpbxQp6wHMDsBTYKdHZdg/LpqBcaTeFbE563Q0P/6/6U+bsiyH+AYnvIHjS378FzDt
	 No2TEdj6wNn9M3lRzucr7mmbf7wSdCXJ1LvZHQKaMIbk6KkMj+s+C2BOqOslhMpI9O
	 3qvNBKoPwnTLA==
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
	Stefan Berger <stefanb@linux.vnet.ibm.com>,
	Jarkko Sakkinen <jarkko.sakkinen@opinsys.fi>
Subject: [PATCH 21/25] tpm2-sessions: Trim away the out-of-date documentation
Date: Sun, 20 Dec 2026 03:10:32 +0200
Message-ID: <20261220011037.1461168-22-jarkko@kernel.org>
X-Mailer: git-send-email 2.47.3
In-Reply-To: <20261220011037.1461168-1-jarkko@kernel.org>
References: <20261220011037.1461168-1-jarkko@kernel.org>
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

From: Jarkko Sakkinen <jarkko.sakkinen@opinsys.fi>

Trim away the out-of-date documentation. It'll be replaced with up to date
documentation.

Signed-off-by: Jarkko Sakkinen <jarkko.sakkinen@opinsys.fi>
---
 drivers/char/tpm/tpm2-sessions.c | 59 +-------------------------------
 1 file changed, 1 insertion(+), 58 deletions(-)

diff --git a/drivers/char/tpm/tpm2-sessions.c b/drivers/char/tpm/tpm2-sessions.c
index aec4fe34b333..f4d3e761fe86 100644
--- a/drivers/char/tpm/tpm2-sessions.c
+++ b/drivers/char/tpm/tpm2-sessions.c
@@ -3,64 +3,7 @@
  * Copyright (C) 2018 James.Bottomley@HansenPartnership.com
  * Copyright (C) 2026 Opinsys Oy
  *
- * Cryptographic helper routines for handling TPM2 sessions for
- * authorization HMAC and request response encryption.
- *
- * The idea is to ensure that every TPM command is HMAC protected by a
- * session, meaning in-flight tampering would be detected and in
- * addition all sensitive inputs and responses should be encrypted.
- *
- * The basic way this works is to use a TPM feature called salted
- * sessions where a random secret used in session construction is
- * encrypted to the public part of a known TPM key.  The problem is we
- * have no known keys, so initially a primary Elliptic Curve key is
- * derived from the NULL seed (we use EC because most TPMs generate
- * these keys much faster than RSA ones).  The curve used is NIST_P256
- * because that's now mandated to be present in 'TCG TPM v2.0
- * Provisioning Guidance'
- *
- * Threat problems: the initial TPM2_CreatePrimary is not (and cannot
- * be) session protected, so a clever Man in the Middle could return a
- * public key they control to this command and from there intercept
- * and decode all subsequent session based transactions.  The kernel
- * cannot mitigate this threat but, after boot, userspace can get
- * proof this has not happened by asking the TPM to certify the NULL
- * key.  This certification would chain back to the TPM Endorsement
- * Certificate and prove the NULL seed primary had not been tampered
- * with and thus all sessions must have been cryptographically secure.
- * To assist with this, the initial NULL seed public key name is made
- * available in a sysfs file.
- *
- * Use of these functions:
- *
- * The design is all the crypto, hash and hmac gunk is confined in this
- * file and never needs to be seen even by the kernel internal user.  To
- * the user there's an init function tpm2_sessions_init() that needs to
- * be called once per TPM which generates the NULL seed primary key.
- *
- * These are the usage functions:
- *
- * tpm2_end_auth_session() kills the session and frees the resources.
- *	Under normal operation this function is done by
- *	tpm_buf_check_hmac_response(), so this is only to be used on
- *	error legs where the latter is not executed.
- * tpm_buf_append_name() to add a handle to the buffer.  This must be
- *	used in place of the usual tpm_buf_append_u32() for adding
- *	handles because handles have to be processed specially when
- *	calculating the HMAC.  In particular, for NV, volatile and
- *	permanent objects you now need to provide the name.
- * tpm_buf_append_hmac_session() which appends the hmac session to the
- *	buf in the same way tpm_buf_append_auth does().
- * tpm_buf_fill_hmac_session() This calculates the correct hash and
- *	places it in the buffer.  It must be called after the complete
- *	command buffer is finalized so it can fill in the correct HMAC
- *	based on the parameters.
- * tpm_buf_check_hmac_response() which checks the session response in
- *	the buffer and calculates what it should be.  If there's a
- *	mismatch it will log a warning and return an error.  If
- *	tpm_buf_append_hmac_session() did not specify
- *	TPM_SA_CONTINUE_SESSION then the session will be closed (if it
- *	hasn't been consumed) and the auth structure freed.
+ * Cryptographic helper routines for TCG TPM 2.0 integrity sessions.
  */
 
 #include "tpm.h"
-- 
2.47.3

