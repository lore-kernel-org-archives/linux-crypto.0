Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797729070;
	b=BcQA4ynjTLe0AKcOtKOnMP+edGulK/S7ywk65/zvs4OlbYlj8OhRETcCqBJ1/OoOTVq5
	 WZPOHrrJRMPSTiDfxtdrscEzUOikkmhgh5TihVwETdtK0DoV+uxteTfBUzdKvqlIAQFJl
	 esE+Lv8zKSPTDg1a8EuRtPB+oPwbXiDT8K+rHStoJmiVh+LKA62uZedkyU3njWs6v2z+j
	 G8J0/1gYXJhTMs1eqPCOdzuW1k8Y+VZDpMRlA6Wmh2b66gjoFI2WdIqPwK12EwXhRJSZ5
	 UgCuc7buJaotucJX1k0WOIelIyh4PlrpVcEg1fZOsTdBzjMcoy1t3RZB5OLSd4m68lA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797729070;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Transfer-Encoding;
	bh=2ytLgjPgM/vsuhIkjORCOfcKx3N6sC0lc5R2VNQ65NM=;
	b=CEUzRWlpjyFqtWcQ641MzlSNlXQ7byn9c+uMFRUykvXP2Iv6ESW4GrB3y8s4JKJfkDr7
	 Qg1ITc3U3Nby1OdW1Slc0o5I0yMJuT2qrbv/j974uFUOiUp7Vfd+8ymIxaipQIbO3zaBA
	 pCdvtpN64uJuKcmgREJomB7n8ZWl0h9aGDDa0OsQT7LtEnkDawqEXGglTon+2F2/EU9Uj
	 ag5MmQLWKB+NlkRm0aYuElCNMAx62wMuJmIlFCGYlOdv78oKC4N6rkLfu2Yz0V6SV9dIr
	 SPqhZRr23KMoQFDitcwX2mNVdX1I13q14d+m0xanMVRQt+DAg1epGFByNdnXOefpYpw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=QLNagbL0;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with UTF8SMTPS id 693D4606A334;
	Sun, 20 Dec 2026 01:11:10 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=QLNagbL0
Received: by smtp.kernel.org (Postfix) with UTF8SMTPSA id AE4371F000DC;
	Sun, 20 Dec 2026 01:11:09 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797729070;
	bh=2ytLgjPgM/vsuhIkjORCOfcKx3N6sC0lc5R2VNQ65NM=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=QLNagbL0O7ajluezZJSuNGvV/UFLd4CxwNsYMsEJ403NrXgqLKuI5tjC04FmQySoc
	 4BdxyolkoVkZEfpV0cn05rs9RHf1FuT1WvVIczNhf9G3GK6HoHVf8W/QGgadOhL/ND
	 0ymzLU5tdvPt/Kh1fMT1kV/0+pAru8rR7Y/WpdokUf+D9Q3WGhkpfjo0JS3c2h54G1
	 gxhKAmd8vNWgw1SBbwtSIxXPvDDGj9LcZV45GTs6IOLmoLDNfgWw8j1ZqXUuYa/qoS
	 59ztFR8besuJRkun2NxSzSCLeIXBMp5/CRQQ/bxtzS+jF+MfWTkzqwezQ9i2dzzxYD
	 LWklKaxmjk9nQ==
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
Subject: [PATCH 06/25] tpm2-sessions: Reject mismatched response session attributes
Date: Sun, 20 Dec 2026 03:10:17 +0200
Message-ID: <20261220011037.1461168-7-jarkko@kernel.org>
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

The response HMAC uses the command's session attributes without checking
the byte returned by the TPM. Reject mismatched attributes before computing
the HMAC.

Fixes: 1085b8276bb4 ("tpm: Add the rest of the session HMAC API")
Link: https://lore.kernel.org/r/32a8d3f585f08d3f19a591c456fc6cf597627dd8.camel@HansenPartnership.com
Signed-off-by: Jarkko Sakkinen <jarkko.sakkinen@opinsys.fi>
---
 drivers/char/tpm/tpm2-sessions.c | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/drivers/char/tpm/tpm2-sessions.c b/drivers/char/tpm/tpm2-sessions.c
index 0ac7386e7d42..5aea044b5f6d 100644
--- a/drivers/char/tpm/tpm2-sessions.c
+++ b/drivers/char/tpm/tpm2-sessions.c
@@ -831,6 +831,8 @@ int tpm_buf_check_hmac_response(struct tpm_chip *chip, struct tpm_buf *buf,
 	memcpy(auth->tpm_nonce, &buf->data[offset_s], len);
 	offset_s += len;
 	attrs = tpm_buf_read_u8(buf, &offset_s);
+	if (attrs != auth->attrs)
+		goto out;
 	len = tpm_buf_read_u16(buf, &offset_s);
 	if (offset_s + len != tpm_buf_length(buf))
 		goto out;
-- 
2.47.3

