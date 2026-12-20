Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797734307;
	b=t40z+HIXl3rqzMTnu+08y2FMx99KpGaeVkW5aJXjWGr+ts8XcyS29g3qiBOIlv1oFXgK
	 rMl1Dgvvd+EQh7blfxyHLfvK5sfRAIwDji8Qkqq13xAO1dLMVoSRgJTJ38ONlaXVRMm0o
	 o26BSPa3YVVC9sonrhExE32xe70PEQdNSYup0ZFbE+B3Uhidv7GLvCB9XfUYmjQ2s8w9j
	 f/JIx6trzME+tfUX0JCYlYI6rL+HQyzV5vn+BazqSfMz2ckVJmqLOGEhV8fm+aTvVOmD7
	 Uq77wXe3fLbTXjT/j3QYFgflJdykIEWxcKpj54Qo4SKinbVj9ykfIMBDxFVEouTCXSg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797734307;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Transfer-Encoding;
	bh=2ytLgjPgM/vsuhIkjORCOfcKx3N6sC0lc5R2VNQ65NM=;
	b=OQGRqrRMu2MbEolcDgq7JID+di9Y8jIZY5PEKZdqxsXrMRPjUpm1QjxtCCLpY9rE2QwA
	 wB+0P/LeL09uWRuuuN0lUyK6X6MUEdZDwwBurF0O0vwjQZHa7ZtWmxJnQyx5UGsBfPs+/
	 U8rhwcGGMPw0py33Ad0PVUcrv3CsAGlIxbJYYeeD0oFwKqBLSiSwvbARfVzXLD096d9Ho
	 LR8mnJfU5qjuNz3vhp2F/Zxem40okyHK1RaLZXucTQI+1yVb5uP8PWj5S29R2zI9An/eA
	 nsQHiz+eSKdmlrxA3Ynr3ME4pmgsMESl/U5x9Lk8mtNSMafdJQMJ0dMLtTezYIxnvIg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=WGtfAhcx;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with UTF8SMTPS id A5701606A325;
	Sun, 20 Dec 2026 02:38:27 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=WGtfAhcx
Received: by smtp.kernel.org (Postfix) with UTF8SMTPSA id BC21F1F000DA;
	Sun, 20 Dec 2026 02:38:26 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797734307;
	bh=2ytLgjPgM/vsuhIkjORCOfcKx3N6sC0lc5R2VNQ65NM=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=WGtfAhcxcYyo8/cT02jHgeLpIV1S8CWKl6NhMt4p5HnxHlG9Tl836XP5p9ZvCw87M
	 E/EL9RbF1uErDG+uv20CFG6L1sIlioBu/lt/IjWDC4ertWgrpYE0oiXzb4x8CTtD13
	 EqYw4xxKYjBiPRwLPNbbDFW5fGFXK+ftQUjsBGmzmtwmpnvHINiKuvplZ9FCGqgAi9
	 gHYSp/dLvNwwnxBmAkdi8BLMe7xogOLZG+oZ+uV69WuFQsha5VCw1XM1CDVlJdYPYI
	 nRBZIiweQJDhFh5loCHTrUwDwurNiHQiToiKx0LOBKZMGHQ3aVsIkitGLolAlre9qV
	 DZufdeRuNcFSQ==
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
Subject: [PATCH v2 06/25] tpm2-sessions: Reject mismatched response session attributes
Date: Sun, 20 Dec 2026 04:37:29 +0200
Message-ID: <20261220023749.2382873-7-jarkko@kernel.org>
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

