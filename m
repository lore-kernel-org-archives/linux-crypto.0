Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797454942;
	b=oMF70EplAFkG7syjQE66Ze7wCn3T6dcNNfCLj7+kJHnCpWQjHyDAI09t/Qhk3ljNv+wq
	 5qfkQm9PGncZv+w7q7U1aTZ9u9prvbXyi3yR4bqTSWNHe0DmBLgaTmSMST8s6uhygWDJ0
	 MsMWQu1SATE9mp76MX+Y8xpMYZbMeNu9/S7Of7IuDswJb39/3uI1JFN3Zwy2T1PzmGyP0
	 iEeluQXkk8krUjEgiVJiRc6OqWd/C557qogqgAueJHwGsYTrRUPbCyq4JLqpyJp8bcj+6
	 yWSFz/XjWhXXazknlhkwYqcRcQzON5BxN0vJ3xj5waeJt4wbhcEhQe+8zb1WeXJBhog==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797454942;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Transfer-Encoding;
	bh=jHkte7ghUqf4EWudbL2qYcSMLJ1J81+o6y2Mi6r0q0I=;
	b=lysGrymz3Tek7xlpaEQiY/9fTREjxVVt2hXCLLc9Q5MKAt/saOKgqUoWGfr/K/wCURLF
	 wWp7UmI4igW2YnNgEzaPQqcPSWzfNnh1mBp6rnuEVFPwobNFDoVZ8uLyXr2AmMWVld9qp
	 Cpiow+AJUpASJ9pIHrEhLlugyYON/fFYGY+6gR6Z3sJwIjVjko7v5qb68YLNNYqpnzDDR
	 tSr0N3x/2vRs4ENL7F/9xKKesjYGB1wC0urVFTOM7hFvg/lerHQONYV6YyYhvrhWYFDgd
	 mgOwqnGGNQMkw4hxQbiLED8ndVpiSJIM4bU34McAahVs+SEkcpMpYlzPpCUsEy+N8nA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=GVGFHeE+;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with UTF8SMTPS id 4231760A2627;
	Wed, 16 Dec 2026 21:02:22 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=GVGFHeE+
Received: by smtp.kernel.org (Postfix) with UTF8SMTPSA id 5CB8F1F00936;
	Wed, 16 Dec 2026 21:02:21 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797454941;
	bh=jHkte7ghUqf4EWudbL2qYcSMLJ1J81+o6y2Mi6r0q0I=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=GVGFHeE+dEJ8jXILzHYQVQIQ0Zl3H3DKQUGYCYVRXhdPTMQZNJ34eMIFobdg8WJ1J
	 yUJY3U7sDvAoH1OQUdw49gVUB8w/UeBMmjfq2LLPHcF4uBZYRPH/psYrRxo7opQjKc
	 A4c4jnsUhcLyBzaV3aJvxZxiaJMT7jijTk7XGwRdIM/BB0alq9eN5VsXLzFLWGcKI2
	 VdckDXTY2/+GurQ8QaQfTK4zzRUNLX4cF0CAjYK8YkchniZf9O+OeNw9GQJ/2HRnaT
	 dNZMhITTNuZl8TDjFCPuuNvfTAEx0ZjMwCF+Wum8nEv/0lRGCagkLkn8JLnv5z5mdW
	 7QFxYxgX5+XCw==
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
Subject: [PATCH v3 16/37] KEYS: trusted: Validate the TPM2_Unseal response parameter area
Date: Wed, 16 Dec 2026 23:00:50 +0200
Message-ID: <20261216210111.2704474-17-jarkko@kernel.org>
X-Mailer: git-send-email 2.47.3
In-Reply-To: <20261216210111.2704474-1-jarkko@kernel.org>
References: <20261216210111.2704474-1-jarkko@kernel.org>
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

The unseal path reads the data length at a fixed offset without
checking the response tag or parameter size. Use the fallible buffer
readers and require the parameter area to contain exactly one sized
payload. Strip the legacy migratable flag before copying the data.

Signed-off-by: Jarkko Sakkinen <jarkko@kernel.org>
---
 security/keys/trusted-keys/trusted_tpm2.c | 52 ++++++++++-------------
 1 file changed, 23 insertions(+), 29 deletions(-)

diff --git a/security/keys/trusted-keys/trusted_tpm2.c b/security/keys/trusted-keys/trusted_tpm2.c
index fe17834effc1..b6320afc9df0 100644
--- a/security/keys/trusted-keys/trusted_tpm2.c
+++ b/security/keys/trusted-keys/trusted_tpm2.c
@@ -435,11 +435,13 @@ static int tpm2_unseal_cmd(struct tpm_chip *chip,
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
 
@@ -489,34 +491,26 @@ static int tpm2_unseal_cmd(struct tpm_chip *chip,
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

