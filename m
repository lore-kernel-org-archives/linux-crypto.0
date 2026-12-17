Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797466144;
	b=tSjKnOOPyJlcPocQAbIYnBnubilF78ea6/vFg4E1ihdvEQinblOarT985mSM9t9tgtoi
	 /EstCwuIHEc7Zo0tPQY6/UXnbdBRQLA+P7sBSB/9TX+iS3xSQBG7++paktLprCO/p6e6q
	 HkKhGlk5Cmb294tB3Us2ZUrK9tqrBV2pYkmvUSF4AagJTjtdGVyF6Fv0fkzA29JuH0D/o
	 7MnBovv4wnFHQLTJCnAnTKWLjnRDDk6TEjeRlMP0mbpHuNI/o9soW6fGqe+u+SGL1sjf9
	 AEDo1pfJyR7DhQVP5jvbT/bs/hwv7gP1sFI5ZKRhoW+d9k+Sv+mtyw58Hj3QxjOn5Fw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797466144;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Transfer-Encoding;
	bh=r9UkMkfGJx6CONTN3IuGooOfvSs5DcJ+RQec0VELNIU=;
	b=v8xvLKaRtmXBVh23RX5dnNKC7g7v0Z17sIbS+WlA8vLUxh6p8dORreS/QEi4ZRdmXiHG
	 H/nLadMMeCT7sUMgXayVgf0XAtOrYZ0deyQIB9ulZWy2HhmuaGyJ3ZlnGh7EO8eV6wNx0
	 LE0sh48BEU5JIHN4CghdD9hUTadg2lVwholfvu4lgcKFN0lxkGWZ+SkR4OkNZVx0XqNas
	 4qy5O7bg3P1rr0UGPqp+7btPq+pPJyRnzzTyp2GTD+ZDbi22JEz23X66R7UvcElizAnVv
	 Ql9kgAyMZzo14GB3iGAVRST8h0plaplGhHjqbsCpwbQ4EegaeOxhHYLLija9RNbHYmg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=BIrQTog0;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with UTF8SMTPS id 1DD5F606A31D;
	Thu, 17 Dec 2026 00:09:04 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=BIrQTog0
Received: by smtp.kernel.org (Postfix) with UTF8SMTPSA id 3F2331F01565;
	Thu, 17 Dec 2026 00:09:03 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797466144;
	bh=r9UkMkfGJx6CONTN3IuGooOfvSs5DcJ+RQec0VELNIU=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=BIrQTog0egyIzoEgyxdGJI4jITfDsEwhTYtaLOz+4XTjyYZ86bANWciafJ1g5R9W4
	 BvOc+PEMXnmvBcjz680hW9QX/e6DRYsfyIO5O9thjpyDWfKrSNMtnIqivz/5NP9imt
	 p/AbFI409CbxNSOW2bvNjvZyyXCdMvV/I4GBYi1OinDCU40hfzwhEXUu4nSn5F6tap
	 D2+K45lP6sylfBQ+nFiuuBsf0HPUkUcihXLxJancXknQBju8IOqR4MnXVreNhfVBOA
	 t8oIyZpDP2p1JJ8KCDpbYrCG/BrRL8ux9ckUgAbrWpqxtVm5DgZM4gKXWtPiwCDt50
	 YpziySzLl9GBA==
From: Jarkko Sakkinen <jarkko@kernel.org>
To: keyrings@vger.kernel.org
Cc: Jarkko Sakkinen <jarkko.sakkinen@opinsys.fi>,
	Jarkko Sakkinen <jarkko@kernel.org>,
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
	Mimi Zohar <zohar@linux.ibm.com>,
	Paul Moore <paul@paul-moore.com>,
	Pengutronix Kernel Team <kernel@pengutronix.de>,
	Peter Huewe <peterhuewe@gmx.de>,
	Randy Dunlap <rdunlap@infradead.org>,
	Roberto Sassu <roberto.sassu@huawei.com>,
	"Serge E. Hallyn" <serge@hallyn.com>,
	Shuah Khan <skhan@linuxfoundation.org>,
	sigma star Kernel Team <upstream+dcp@sigma-star.at>,
	Sumit Garg <sumit.garg@kernel.org>
Subject: [PATCH v4 14/37] KEYS: trusted: Accept short TPMKey unseal payloads
Date: Thu, 17 Dec 2026 02:07:39 +0200
Message-ID: <20261217000802.3450604-15-jarkko@kernel.org>
X-Mailer: git-send-email 2.47.3
In-Reply-To: <20261217000802.3450604-1-jarkko@kernel.org>
References: <20261217000802.3450604-1-jarkko@kernel.org>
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
index edd10ea9052a..fe17834effc1 100644
--- a/security/keys/trusted-keys/trusted_tpm2.c
+++ b/security/keys/trusted-keys/trusted_tpm2.c
@@ -439,7 +439,7 @@ static int tpm2_unseal_cmd(struct tpm_chip *chip,
 	struct tpm_buf *buf = tpm_chip_buf(chip);
 	u8 blob_name[TPM2_MAX_NAME_SIZE];
 	u16 blob_name_size = 0;
-	u16 data_len;
+	unsigned int data_len;
 	u8 *data;
 	int rc;
 
@@ -490,9 +490,11 @@ static int tpm2_unseal_cmd(struct tpm_chip *chip,
 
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

