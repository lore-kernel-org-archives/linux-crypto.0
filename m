Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797551538;
	b=2jx7M/RIsBBxAp5aTuC0fHWFyrDkAfWP4+GLRRyFy5JspsGUVL+8FQNjLpyktrLIn3mB
	 C4xIaRFmN00bpuMFVifdMU6NrK6ntuqcA4THzRrASPEcUKVF20GYl3rSbvBhaYVuLmKgf
	 WEpm5aiszuR1vmpn6SWRwlVwB8FnfsT5BEroVlmopFgPm8KHZungURK3wQg0ZIBzb2ENu
	 zGKBylzozjigiXKwP8xel1iNVu23DEXfFdtKyrGVl3VHAhGl+Re7hAvCZMAkcjCoPfMDq
	 b9bunKqYdd7jU9cgt5VMfnv+/n5hWnbbk55H7VZ3MSJcnAPCY5mO/vDER9gn0IFuLsQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797551538;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Transfer-Encoding;
	bh=OQ58eP0q4x8sh6FSJkHR0tz1rrat7r3Q9JqxFOKk/pQ=;
	b=BU4IDCs+vOj5uz9YOqfAkY5c0uwSh72A9DSuAiPWKNN5Yl1ByY+bO8xxxRIzXHu45GTA
	 vjm6nK9aA/rpIj7zvnMn9KMFKI7T95Oqq3Q+vUytZ63dnnfqieXfpC2sB7jbrSzUSYYsp
	 MoutBiKKaWQ6DHhFYPINpDuWlypCSm5+yYsP5DoVLYxckDwIaWVtdHxmvJzCcnRsOQLg0
	 pUsLwkJRD43evBWhJfUWsHecd1kMjaPtmvcoLdXZ5HbRuF5y4iWINjnrMRQRdMiHz8IzH
	 SLs08wxszSWG4T0+zdJvMbJ3I6W52A/bmYWSu1W203HT49oCoEu4nZaZm3s7ncKrgpA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=RjZ9tjnt;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with UTF8SMTPS id 11A55606A688;
	Thu, 17 Dec 2026 23:52:17 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=RjZ9tjnt
Received: by smtp.kernel.org (Postfix) with UTF8SMTPSA id F364E1F000D9;
	Thu, 17 Dec 2026 23:52:16 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797551537;
	bh=OQ58eP0q4x8sh6FSJkHR0tz1rrat7r3Q9JqxFOKk/pQ=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=RjZ9tjnt4X09KHCs6UfgGonZZ4YCA3rSQcOzsJS9KiGqI7pe6VlVTA0wSFR0qZNrv
	 tbpU2+KhcpwElY2qrA02Dsk4QfrTKwZZzHhXBjvRHIwFUpsr8BF8kHs0z/Lu5nxhxX
	 PxyOmRvdCQPjnFVzYlSFyOuIqIqK/RS4AjxYjEQHckSFLaHE0B2ViOb34f7DAhSNSZ
	 fjvs5EN3FJffQ0EnF2Xu9g2XgCVC3F+gPNDaLA231IrEMptFWM3NV8z7u4YFalWj8b
	 9BuQ0FkegwxeMRAURpcQ+gdMW63+Gz+eSLbajIecgl3dM/FwvTRmLJI3rE9SfivHxE
	 yIQjVCq7xujJg==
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
Subject: [PATCH v5 16/38] KEYS: trusted: Validate the TPM2_Unseal response parameter area
Date: Fri, 18 Dec 2026 01:50:44 +0200
Message-ID: <20261217235106.2732079-17-jarkko@kernel.org>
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

The unseal path reads the data length at a fixed offset without
checking the response tag or parameter size. Use the fallible buffer
readers and require the parameter area to contain exactly one sized
payload. Strip the legacy migratable flag before copying the data.

Signed-off-by: Jarkko Sakkinen <jarkko.sakkinen@opinsys.fi>
---
 security/keys/trusted-keys/trusted_tpm2.c | 52 ++++++++++-------------
 1 file changed, 23 insertions(+), 29 deletions(-)

diff --git a/security/keys/trusted-keys/trusted_tpm2.c b/security/keys/trusted-keys/trusted_tpm2.c
index 054498e7a2f0..3d7a23a7584e 100644
--- a/security/keys/trusted-keys/trusted_tpm2.c
+++ b/security/keys/trusted-keys/trusted_tpm2.c
@@ -436,11 +436,13 @@ static int tpm2_unseal_cmd(struct tpm_chip *chip,
 			   struct trusted_key_options *options,
 			   u32 blob_handle)
 {
+	unsigned int min_len = payload->old_format ? MIN_KEY_SIZE : 1;
 	struct trusted_key_tpm *private = options->private;
 	struct tpm_buf *buf = tpm_chip_buf(chip);
 	u8 blob_name[TPM2_MAX_NAME_SIZE];
-	u16 blob_name_size = 0;
-	unsigned int data_len;
+	u16 blob_name_size = 0, data_len;
+	off_t offset = TPM_HEADER_SIZE;
+	u32 param_len;
 	u8 *data;
 	int rc;
 
@@ -490,34 +492,26 @@ static int tpm2_unseal_cmd(struct tpm_chip *chip,
 	}
 
 	rc = tpm_transmit_cmd(chip, 6, "TPM2_Unseal");
-	if (!rc) {
-		unsigned int min_len = payload->old_format ? MIN_KEY_SIZE : 1;
-
-		data_len = be16_to_cpup(
-			(__be16 *)&buf->data[TPM_HEADER_SIZE + 4]);
-		if (data_len < min_len || data_len > MAX_KEY_SIZE)
-			return -EFAULT;
-
-		if (tpm_buf_length(buf) < TPM_HEADER_SIZE + 6 + data_len)
-			return -EFAULT;
-		data = &buf->data[TPM_HEADER_SIZE + 6];
-
-		if (payload->old_format) {
-			/* migratable flag is at the end of the key */
-			memcpy(payload->key, data, data_len - 1);
-			payload->key_len = data_len - 1;
-			payload->migratable = data[data_len - 1];
-		} else {
-			/*
-			 * migratable flag already collected from key
-			 * attributes
-			 */
-			memcpy(payload->key, data, data_len);
-			payload->key_len = data_len;
-		}
+	if (rc)
+		return tpm_ret_to_err(rc);
+
+	if (get_unaligned_be16(buf->data) != TPM2_ST_SESSIONS ||
+	    !tpm_buf_read_u32(buf, &offset, &param_len) ||
+	    !tpm_buf_read_u16(buf, &offset, &data_len) ||
+	    data_len < min_len || data_len > MAX_KEY_SIZE ||
+	    param_len != sizeof(data_len) + data_len ||
+	    offset + data_len > tpm_buf_length(buf))
+		return -EFAULT;
+
+	data = &buf->data[offset];
+	if (payload->old_format) {
+		/* The migratable flag is at the end of the legacy payload. */
+		data_len--;
+		payload->migratable = data[data_len];
 	}
-
-	return tpm_ret_to_err(rc);
+	memcpy(payload->key, data, data_len);
+	payload->key_len = data_len;
+	return 0;
 }
 
 /**
-- 
2.47.3

