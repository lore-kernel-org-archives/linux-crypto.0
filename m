Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797734366;
	b=q5M3oobo9yFAn2KY/BOjfC3fHCCan9wXFhZiHaMvGRWjsyBr1uj6ueBXO/jEl9y8Scz1
	 YHVet4MufAeW1y0WiFKzTGN+CxGVXmWploMj9l0TI4vOCwHuU0iLEufAn/5CulM08BYFw
	 fQ4OJaTwc7acloEPhrMGlkcdcwHP3qHLNRK0B60Ma39T1vvqIg0OREOl7jLWEHk9sCtQw
	 zrYpjwvLrHbWslGYJNTAry6YSG+cfiP4T7tHzAA3+i+pdoK5VuIbOOrErAwjVQDKw2Xig
	 kR1qZ8hN8bR8z9j7eqRajHaWP1y5b8clbvTarHqpPcs2SBLly9DAGnoa+pC/LM1H7+A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797734366;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Transfer-Encoding;
	bh=iH/dgQELmtkHgvS2aMT08e8jjPL7zUJC+qYSAhAcMzM=;
	b=uHZQUL9yNTgtcptc4OyYpaVTdWv6IC7l/O4P1ZlxZEj2uNPiU5MMz1fPJRXerCP3me+8
	 SnQKj/kQeoZboc53ko9zoA+TiFh/BLTTWwC0E/d2MoXoPmB54NrHslzC37pLNprGVeFOO
	 +H8cPFQsuFweNOAM42XZuQYQxcW/GAdREkI5MTRmVWvGN2uLItT+cxLybqiijvfxsl+yh
	 c3FUutEIQVZcCk4Nasul4aTPidiCWT+x0b+P8BBDwfBSIoeGThiw8Yy/b2MJUmy0tNsLC
	 WSF7qTNOeA312SU8582IL97tw7lK4DI45HwxOLwcsijzBNUcn6IHxTwA2EDTaswHfOg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=CwARzXzf;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with UTF8SMTPS id 0EEB8606A6B8;
	Sun, 20 Dec 2026 02:39:26 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=CwARzXzf
Received: by smtp.kernel.org (Postfix) with UTF8SMTPSA id 57A811F008B5;
	Sun, 20 Dec 2026 02:39:25 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797734365;
	bh=iH/dgQELmtkHgvS2aMT08e8jjPL7zUJC+qYSAhAcMzM=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=CwARzXzfzegRDyt3FBU6zOqgwS0SmE5Cm2RZt0zdKUrVbh9TzLeehwi07SW1lWj3m
	 la+4rNgLSMXB7WhQE6SFQkIZ1KCOpBHhCUdTnQsQAODGicjKnrGfe18IyIlTT0yL1R
	 2WNc5X47Qq2BZ9WMcpn16iNyqf233s7rLNcOvmmLRWp4M5Yqz6gPRezWNcT8DPSehk
	 R3Fmamav/Q4OPXvR2xbI/6RIugNhWzA8FK10R9RuDjr/j/Q1eqwOOZcKzpwjDcbnz6
	 9VEQNsIeJRn/kJ04wUsbSYKOo5LHm9ZfVwMpIiYuazSf6aIPoz+rMyMpHAMnJi6348
	 gH9EmKE7nioWw==
From: Jarkko Sakkinen <jarkko@kernel.org>
To: keyrings@vger.kernel.org
Cc: Jarkko Sakkinen <jarkko@kernel.org>,
	linux-crypto@vger.kernel.org,
	linux-hardening@vger.kernel.org,
	linux-integrity@vger.kernel.org,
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
Subject: [PATCH v2 21/25] tpm2-sessions: Trim away the out-of-date documentation
Date: Sun, 20 Dec 2026 04:37:44 +0200
Message-ID: <20261220023749.2382873-22-jarkko@kernel.org>
X-Mailer: git-send-email 2.47.3
In-Reply-To: <20261220023749.2382873-1-jarkko@kernel.org>
References: <20261220023749.2382873-1-jarkko@kernel.org>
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
index ed4f9556eef7..422b41a8ca44 100644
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

