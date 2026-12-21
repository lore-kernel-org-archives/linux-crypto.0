Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797838731;
	b=Oi832FRw+YeCDhCuR2Twg0d2BIp2mPDytc8MpHp62IU2F9vw3v3ofq8Vliz04wiUBNiU
	 6+L16hY0H24XCdl9Jz9ogGtzNTzPNnmpsxml8IwTuFd3uhFWtpUs0Zgx8NIgy2Ar1H9Z4
	 wB1PXRybkhPUTqbKsouXQgFEYTIjBe5DBAU/a+IkiHsQ9uZwx4uhytrQW7E6RO8uBddOm
	 ZeApuC8Erv9XaTaD3jH2C3n4/LVd97DFxmPzMDPfOgqzKkpR9mOV8J+KjS8UeCYZ3WD0k
	 EuCjCBQ+RQaXlSlJfFt0EYjI4pHzrzhSHE6siQmckBZX6a+fdMzOof3fFqkrDOA/odQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797838731;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Transfer-Encoding;
	bh=1DlJvbd4JvXWUn/1FC4pQz2SoJEBGthpIqTevHRPOxw=;
	b=GFoNEcyTGEhxeNnC88ERSIU8mcwF1PaUZlTeMEWV3Ix+KVt9BF2kJOSscO0gA7zLBXPH
	 AUbA9zKerdcYUTAeqHQIL5ugYNry0aOddVzosqQh743FfRl0E/4sMBZNsWDGLK7ePkNJD
	 jlYkAH+K/t+1YJLkMn43aLrbwJ67b3vp/CVwrvVXDMxHrt/gR5KORfdxW4BnVwswzksdU
	 +Kblh8kOQDXKtym+FmanYM9UiXfYEuxvx6YVFpBqptRFR9OOSbaGyRlmx+LLxqzIvUK7b
	 1G44CUGKGfQIKOCo1n3KkCLhoSeSxVd9b/+xFZ60yWoGLUZN4P0XkLNgQE/NPhS7/2g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=K3VvJ9gY;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with UTF8SMTPS id BA3D4606A333;
	Mon, 21 Dec 2026 07:38:51 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=K3VvJ9gY
Received: by smtp.kernel.org (Postfix) with UTF8SMTPSA id CF5621F000DE;
	Mon, 21 Dec 2026 07:38:50 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797838731;
	bh=1DlJvbd4JvXWUn/1FC4pQz2SoJEBGthpIqTevHRPOxw=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=K3VvJ9gYutrr4GNGPD4+OIGejHz2VGw3Ri8Cj8KEAQU0fjm1diPEAH0/h8YKPEHQh
	 Niwc0gC4j2R0NIF0jLMXJzSR+K7vZhLtlOTwzIitnPglDCnvyg+tbyNev1rBu1jgY5
	 716HsTTvxSpnH9NohjlvXfVeaMVakYDRfm7YCYM+Z6xLAEb0na3d10bdOM/7kfGUBu
	 eBuUwjvDZdUUwgHuqI0fb5E/hdVGxlm5a4BJhCbd2/tF5oZNnlwcIa1KJxqjtem2SH
	 N/26HcpMUWz0H4r5IUPZyij06agbNGSFBaD35bPL4XAKQiW0ok8XvtlFEyBEW3R10b
	 2wv787Fel88NA==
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
	stable@vger.kernel.org
Subject: [PATCH v4 01/17] tpm: Skip missing sessions when loading a TPM space
Date: Mon, 21 Dec 2026 09:38:24 +0200
Message-ID: <20261221073841.3407880-2-jarkko@kernel.org>
X-Mailer: git-send-email 2.47.3
In-Reply-To: <20261221073841.3407880-1-jarkko@kernel.org>
References: <20261221073841.3407880-1-jarkko@kernel.org>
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

If ContextLoad returns -ENOENT for a saved session, tpm2_load_context()
leaves the offset at the rejected blob. The next session slot then
tries to load the same blob and can lose a session that is still valid.

Advance the offset past the rejected blob. Clear the missing session's
slot and proceed to the next one without checking its returned handle.

Cc: stable@vger.kernel.org
Fixes: 8c81c24758ff ("tpm: fix use after free in tpm2_load_context()")
Signed-off-by: Jarkko Sakkinen <jarkko@kernel.org>
---
 drivers/char/tpm/tpm2-space.c | 6 ++++--
 1 file changed, 4 insertions(+), 2 deletions(-)

diff --git a/drivers/char/tpm/tpm2-space.c b/drivers/char/tpm/tpm2-space.c
index 5b0f233db898..dd37182727c7 100644
--- a/drivers/char/tpm/tpm2-space.c
+++ b/drivers/char/tpm/tpm2-space.c
@@ -91,6 +91,7 @@ int tpm2_load_context(struct tpm_chip *chip, u8 *buf,
 		 * flushed outside the space
 		 */
 		*handle = 0;
+		*offset += body_size;
 		return -ENOENT;
 	} else if (tpm2_rc_value(rc) == TPM2_RC_INTEGRITY) {
 		return -EINVAL;
@@ -190,9 +191,10 @@ static int tpm2_load_space(struct tpm_chip *chip)
 		rc = tpm2_load_context(chip, space->session_buf,
 				       &offset, &handle);
 		if (rc == -ENOENT) {
-			/* load failed, just forget session */
 			space->session_tbl[i] = 0;
-		} else if (rc) {
+			continue;
+		}
+		if (rc) {
 			tpm2_flush_space(chip);
 			return rc;
 		}
-- 
2.47.3

