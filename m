Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797466151;
	b=p+d+MU5WIfeztjlshwx31LjwjvLAhFVl9UKAm8hI7hSjMYWs9Jy49OGbZr02U8lJ1bGh
	 2mPBFxG0Mwukqc/Fi5hWM1Beu7FulMzdqZSrboQFsZQpNCQQiZ/0Qi5TWZrhlKoLnZcMB
	 5fXr8vi9SlATXblBlXqL1a+Sp6npg92bAkjo1mHgpmxe+qer/sXqrtFG17KYQbfdoX5ZD
	 TpOJ3kkDGgCp2nm84uq9Bfzs4dBBJWH5Bg+360YrRX7QQt5f+PPqpI2wygmdJ4lXgGKNR
	 KXpEKGYE2sbHgkFUS0of0ZbTe53fu22YrgJ2R3JkhxB/onxFZiaKSSL2Y9HoglEbvRw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797466151;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Transfer-Encoding;
	bh=njx0bMnmt/h82pBCXvtz1d0oUyAjlKjhCGSeFFd2Dco=;
	b=gFFu/zMCxhsasHtWu1CUO7j+Xa8WzLY6ggfT8ROwL8TKpEC6hck6ydJmtNyBXs5SfZmH
	 Em+En+BpOjNfRfZrRN0SDPPWrlGihjaOD7wSh8iosO86RXuIeZhypjkOOl5NNt1Is3RBi
	 LaqiDWhs8iMIfNH1JQYuhcoosQE84A2uEp/cvAkA0wdz4FBEzxzp701q40f6yHc6aqhf8
	 4KqgvssHYY1Lc+hxsY9EFpq9LOp/1tXkfvFr2niF134mIfmxTWPpLPvUomC3wW0b9jSfi
	 jSvT0fLyToLc2HLr62YMrD3GBGIby8Pv5RCeJzOezxA2moEQa+c1dzoH6SomWw5BEVA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=HpNmm6L1;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with UTF8SMTPS id A96F4606A322;
	Thu, 17 Dec 2026 00:09:11 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=HpNmm6L1
Received: by smtp.kernel.org (Postfix) with UTF8SMTPSA id D4DCF1F01564;
	Thu, 17 Dec 2026 00:09:10 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797466151;
	bh=njx0bMnmt/h82pBCXvtz1d0oUyAjlKjhCGSeFFd2Dco=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=HpNmm6L13k5uC7qvDlY9Bd6rX4MvYJnXX60ZARo4OzLkUq4PWODb8add3u5pzLK0L
	 Cnds7RG/Rwrl5s8ZsEVnAMnjd5xTjJ2kqZZQCr5E1klPNOL7Cvvonxkr2YxuUIB1dH
	 WRNZHqoIwhRwftNQIZE8Qw2P4XkwTu9ezlmdiFWbTPFVCOQyghshOeQQs80AgAqJO+
	 GumU25+3ljXLiskLfaQQ8+J/E7tLyreHj7sonVwlC3bQ1+1w2rTR9Arl/4OI8WhDAv
	 7l1k/yZjSsL6bSWMj3zm8eezj8RI7wQmaPDyBsl3EDKw/DggeC6WclAni8t+M4GtA5
	 fWJtUuLhjkJEw==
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
Subject: [PATCH v4 16/37] KEYS: trusted: Validate the TPM2_Unseal response parameter area
Date: Thu, 17 Dec 2026 02:07:41 +0200
Message-ID: <20261217000802.3450604-17-jarkko@kernel.org>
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

The unseal path reads the data length at a fixed offset without
checking the response tag or parameter size. Use the fallible buffer
readers and require the parameter area to contain exactly one sized
payload. Strip the legacy migratable flag before copying the data.

Signed-off-by: Jarkko Sakkinen <jarkko.sakkinen@opinsys.fi>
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

