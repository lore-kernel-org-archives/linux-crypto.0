Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797551530;
	b=Vuqq5t0lq4G2Yo9XyN825Op67rYk2nbOQO6sWftpSpwLhpTmM8z+x27O+EOCFRuCwNc4
	 f9WREUsVnwZfXAjdgl5Hs8rM711quxAh1FpgdUNuNrytm3enoz2B6gx5ioD7iSxyNcZIp
	 8jvaEmcg64e2mESNkw7uwgrns7Tq0EyBhi/nNHIidyQLn1MryEd9yoFvgsrv/UkkNWvI8
	 UdbP5/nbT5tbKzuaAPQr3VKd3IqLmughlV0Ugz3dOH9tdvbtrkd8gVzr+n46MmViDMHUW
	 MkytBcQeFPLiBj8WamyfOTB4Nn3BrD+o3YVLcrhfXWVBX3kOEiovTXpfozkEKktFy+g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797551530;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Transfer-Encoding;
	bh=a8ZGooEAr4wwAl2M05P5kINoGw6TnvQ0fYfzCBGs3LM=;
	b=nBQ0IDZhDZo4svU3UrIeIe2dHqA70w8XiTLhjDEhvi4HuLD7XssBylKQOwDMc9saEEX9
	 54ONBHRq/LGYSql6Z6e3+dwl+xIuJ3anFeqE2g4ONvUX2koiclmb9paXsU/FGMcwLsBrU
	 Pun8kZarfXi2bkdcC4K9Y1YjGBBnJTTWZOAMPTmIYIfufKgF1fQ8G3ix0KwX31OD8kZq9
	 hsxm9zo8Htwq/0Sl1PEP4xNvKxSIm5RrXls8V1yt32GwigddvYadtzR7/ItSzf9av1xub
	 W5VePjudUVGxqzKWHgAqsrzi0XtdcO83MQSoqJEDxj72xG6XW4fyg480DFZXKm8LCZQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=M4KDmasF;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with UTF8SMTPS id 69DDC606A33F;
	Thu, 17 Dec 2026 23:52:10 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=M4KDmasF
Received: by smtp.kernel.org (Postfix) with UTF8SMTPSA id 9B1831F000DA;
	Thu, 17 Dec 2026 23:52:09 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797551530;
	bh=a8ZGooEAr4wwAl2M05P5kINoGw6TnvQ0fYfzCBGs3LM=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=M4KDmasFVb/Y3NRI3yhD3Zmd5llr7+AtihTck1jNmNp569yfSKaHwSjGviT1a0fj4
	 FRPKIHZw7ajVbhD0kJywNYbr0/xL2KWZuS2M2E8opZRu6FoUjgaYM8eSqaq+iMt2kp
	 ZOiGo864uHJmjSt8dSkzlt9g6jNMcwvZ1FtZXbR4zMoQv63s2E/60c/7nJyJYF+afP
	 ebnGBxxosx3bk/cr5U8ob/GqfrVNguxl6UWjNu6+cH9dEH/4wRyZRkH5mdj1q1xT3t
	 bnVXC9GFYnrQA8Ptt8sAZTFxhuWgkpJid8o+iLYBweEGqyQksqe/6iogGSOStVLDuL
	 HGJxsyOUAECTg==
From: Jarkko Sakkinen <jarkko@kernel.org>
To: keyrings@vger.kernel.org
Cc: Jarkko Sakkinen <jarkko@kernel.org>,
	linux-crypto@vger.kernel.org,
	linux-doc@vger.kernel.org,
	linux-hardening@vger.kernel.org,
	linux-integrity@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	linux-kselftest@vger.kernel.org,
	linux-security-module@vger.kernel.org,
	Ahmad Fatoum <a.fatoum@pengutronix.de>,
	Ard Biesheuvel <ardb@kernel.org>,
	David Gstir <david@sigma-star.at>,
	David Howells <dhowells@redhat.com>,
	Dmitry Kasatkin <dmitry.kasatkin@gmail.com>,
	Eric Biggers <ebiggers@kernel.org>,
	Eric Snowberg <eric.snowberg@oracle.com>,
	"Gustavo A. R. Silva" <gustavoars@kernel.org>,
	Hannes Reinecke <hare@kernel.org>,
	James Bottomley <James.Bottomley@HansenPartnership.com>,
	James Morris <jmorris@namei.org>,
	"Jason A. Donenfeld" <Jason@zx2c4.com>,
	Jason Gunthorpe <jgg@ziepe.ca>,
	Jonathan Corbet <corbet@lwn.net>,
	Kees Cook <kees@kernel.org>,
	Matthew Garrett <matthewg@nvidia.com>,
	Mimi Zohar <zohar@linux.ibm.com>,
	Paul Moore <paul@paul-moore.com>,
	Peter Huewe <peterhuewe@gmx.de>,
	Randy Dunlap <rdunlap@infradead.org>,
	Roberto Sassu <roberto.sassu@huawei.com>,
	"Serge E. Hallyn" <serge@hallyn.com>,
	Shuah Khan <skhan@linuxfoundation.org>,
	Sumit Garg <sumit.garg@kernel.org>,
	Jarkko Sakkinen <jarkko.sakkinen@opinsys.fi>
Subject: [PATCH v5 14/38] KEYS: trusted: Accept short TPMKey unseal payloads
Date: Fri, 18 Dec 2026 01:50:42 +0200
Message-ID: <20261217235106.2732079-15-jarkko@kernel.org>
X-Mailer: git-send-email 2.47.3
In-Reply-To: <20261217235106.2732079-1-jarkko@kernel.org>
References: <20261217235106.2732079-1-jarkko@kernel.org>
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

The kernel applies the 32-byte minimum for new keys to unsealed TPMKey data
too. For example, with an empty-auth parent at 0x81000042, the TPM returns
four bytes but the kernel rejects them with -EFAULT:

  tpm2sh seal 81000042 sha256 --data 01020304 -O short.pem
  tpm2sh load --kernel short-key -I short.pem 81000042

Accept 1 to 128 bytes of plaintext when unsealing an ASN.1 TPMKey. Keep the
32-byte minimum for new keys and legacy blobs.

Signed-off-by: Jarkko Sakkinen <jarkko.sakkinen@opinsys.fi>
---
 security/keys/trusted-keys/trusted_tpm2.c | 6 ++++--
 1 file changed, 4 insertions(+), 2 deletions(-)

diff --git a/security/keys/trusted-keys/trusted_tpm2.c b/security/keys/trusted-keys/trusted_tpm2.c
index e4b706bfe36f..054498e7a2f0 100644
--- a/security/keys/trusted-keys/trusted_tpm2.c
+++ b/security/keys/trusted-keys/trusted_tpm2.c
@@ -440,7 +440,7 @@ static int tpm2_unseal_cmd(struct tpm_chip *chip,
 	struct tpm_buf *buf = tpm_chip_buf(chip);
 	u8 blob_name[TPM2_MAX_NAME_SIZE];
 	u16 blob_name_size = 0;
-	u16 data_len;
+	unsigned int data_len;
 	u8 *data;
 	int rc;
 
@@ -491,9 +491,11 @@ static int tpm2_unseal_cmd(struct tpm_chip *chip,
 
 	rc = tpm_transmit_cmd(chip, 6, "TPM2_Unseal");
 	if (!rc) {
+		unsigned int min_len = payload->old_format ? MIN_KEY_SIZE : 1;
+
 		data_len = be16_to_cpup(
 			(__be16 *)&buf->data[TPM_HEADER_SIZE + 4]);
-		if (data_len < MIN_KEY_SIZE ||  data_len > MAX_KEY_SIZE)
+		if (data_len < min_len || data_len > MAX_KEY_SIZE)
 			return -EFAULT;
 
 		if (tpm_buf_length(buf) < TPM_HEADER_SIZE + 6 + data_len)
-- 
2.47.3

