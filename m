Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797009377;
	b=GBz4A9ynbCvVWjwIhWmGtSgUoRnCgv69oSev7v/mrqDDlfzQhI9BYsryJjsrz7C1P/fU
	 emKW9uYURsLnm1i+1snZtyfc2ULnkXh73P67YSDsCh9Y9TlS3sv4LPuaTGgO7/ZtVX0rr
	 xhbydLDWSuzU65uE7INLUs/pNslxPigvwKvI9A7g8Y7AiBRSZLBJUKYBF/cQD8OPIjLXi
	 TIhTij5p3Ety+9vFWYgS7ADVM7ZjvWXUzBAT+AJA3XhoaAA21pxRHXQwDJXgy+mx74W6N
	 pTOx+14qTz5FBDg6be06lQmptZLlaKgLjJF5QpwsMSZhKYCMwVeJBokBwdRI7auaSpg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797009377;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Transfer-Encoding;
	bh=qgcVPOuw1fmoTxLYLs3LxNcR+T6bXfmjBcO+gPNdK+A=;
	b=CNqmKBBSJwSLL2NpoHOL1rQrp8PfFa+o+W6WmhcWu7ofdaKyc3Azjjf6YrQYDEA3xVom
	 +YmMv023jLW4meBxKK/zOvAiscvtb3n72bC0sOzijqHhVkjyH5y+hvynH8OA4xJMdpaFW
	 HZtPfKXbOwteKOEVGk659Ld+NkF9NprzGpHGAFgTFFjROvWPE2+Tav+KHS+UqB++ziWHm
	 vM3j9aT06hfOjGiQXfn30RQIcWPek7APxRZwppF7sx4LdL18b57SF3k45Lgo3QSz5UeTC
	 FGOe53ueEJKJChkxHf4yzRaBDGuQbKYfAtKzobdlWnNfb8bk4VJN/bRYWaO6BrbKplQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=c9yNBKmR;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A43EF606A33F;
	Fri, 11 Dec 2026 17:16:17 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=c9yNBKmR
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 9A0AF1F01564;
	Fri, 11 Dec 2026 17:16:15 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797009377;
	bh=qgcVPOuw1fmoTxLYLs3LxNcR+T6bXfmjBcO+gPNdK+A=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=c9yNBKmR9qnGN6WtHsujqt2T5k+s+6hjrKcr/5Pj2K0aBGWSTXcNyzh0tAberguPO
	 UVeAPemTL21Gl38EGl3AuWGSwLzvQSBmWTZMmyxzcfql7T/v/PieBFvIUSgjoqYGjd
	 Ni+cwEdFRxndf8ct2U9wa+vuF0BzSMIxjbb0OhxlQ2MivOlX5yu6tBvYeCN21YlaK2
	 YkaTfEahWzAar92ui9wrze02kjuDlG7yU+H3MBu7YHr3NoUmJRGeAB5/pgK9rSU8lN
	 oGX4zDaYwkltv3PuhE93fdh1zNztreu1o9b9UqPOxvRelZsNuZexg2DjOiobA1CIwO
	 0x558rJr+HEEA==
From: Lee Jones <lee@kernel.org>
To: lee@kernel.org,
	Ashish Kalra <ashish.kalra@amd.com>,
	Tom Lendacky <thomas.lendacky@amd.com>,
	Herbert Xu <herbert@gondor.apana.org.au>,
	"David S. Miller" <davem@davemloft.net>,
	Brijesh Singh <brijesh.singh@amd.com>,
	Gary R Hook <gary.hook@amd.com>,
	linux-crypto@vger.kernel.org
Cc: linux-kernel@vger.kernel.org,
	stable@vger.kernel.org
Subject: [PATCH 06/12] crypto: ccp - Validate firmware-returned blob lengths before copy_to_user()
Date: Fri, 11 Dec 2026 17:14:13 +0000
Message-ID: <20261211171522.144882-7-lee@kernel.org>
X-Mailer: git-send-email 2.56.1.987.g2ec0ab4260-goog
In-Reply-To: <20261211171522.144882-1-lee@kernel.org>
References: <20261211171522.144882-1-lee@kernel.org>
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

sev_ioctl_do_pek_csr(), sev_ioctl_do_get_id2(), sev_ioctl_do_get_id(),
and sev_ioctl_do_pdh_export() pass the firmware-returned output length
directly to copy_to_user() without verifying that it does not exceed
the allocated kernel buffer size.  A buggy or malicious PSP firmware
returning a larger length causes out-of-bounds slab reads into user
space.

Save the allocated buffer length(s) before issuing the firmware command
and return -EIO if the firmware-returned length exceeds the allocation.

Fixes: e799035609e1 ("crypto: ccp: Implement SEV_PEK_CSR ioctl command")
Closes: https://sashiko.dev/#/bug/linux-3d026fd1-a5f1-4df4-b5cd-9869a785c283
Cc: stable@vger.kernel.org
Signed-off-by: Lee Jones <lee@kernel.org>
---
 drivers/crypto/ccp/sev-dev.c | 30 ++++++++++++++++++++++++++----
 1 file changed, 26 insertions(+), 4 deletions(-)

diff --git a/drivers/crypto/ccp/sev-dev.c b/drivers/crypto/ccp/sev-dev.c
index 0b5c4a9676c5..b964868cc442 100644
--- a/drivers/crypto/ccp/sev-dev.c
+++ b/drivers/crypto/ccp/sev-dev.c
@@ -2022,6 +2022,7 @@ static int sev_ioctl_do_pek_csr(struct sev_issue_cmd *argp, bool writable)
 	struct sev_data_pek_csr data;
 	void __user *input_address;
 	void *blob = NULL;
+	u32 orig_len = 0;
 	int ret;
 
 	if (!writable)
@@ -2045,6 +2046,7 @@ static int sev_ioctl_do_pek_csr(struct sev_issue_cmd *argp, bool writable)
 	if (!blob)
 		return -ENOMEM;
 
+	orig_len = input.length;
 	data.address = __psp_pa(blob);
 	data.len = input.length;
 
@@ -2082,7 +2084,9 @@ static int sev_ioctl_do_pek_csr(struct sev_issue_cmd *argp, bool writable)
 		goto e_free_blob;
 
 	if (blob) {
-		if (copy_to_user(input_address, blob, input.length))
+		if (input.length > orig_len)
+			ret = -EIO;
+		else if (copy_to_user(input_address, blob, input.length))
 			ret = -EFAULT;
 	}
 
@@ -2751,6 +2755,7 @@ static int sev_ioctl_do_get_id2(struct sev_issue_cmd *argp)
 	struct sev_data_get_id data;
 	void __user *input_address;
 	void *id_blob = NULL;
+	u32 orig_len = 0;
 	int ret;
 
 	/* SEV GET_ID is available from SEV API v0.16 and up */
@@ -2774,6 +2779,7 @@ static int sev_ioctl_do_get_id2(struct sev_issue_cmd *argp)
 		if (!id_blob)
 			return -ENOMEM;
 
+		orig_len = input.length;
 		data.address = __psp_pa(id_blob);
 		data.len = input.length;
 	} else {
@@ -2800,6 +2806,10 @@ static int sev_ioctl_do_get_id2(struct sev_issue_cmd *argp)
 		goto e_free;
 
 	if (id_blob) {
+		if (data.len > orig_len) {
+			ret = -EIO;
+			goto e_free;
+		}
 		if (copy_to_user(input_address, id_blob, data.len)) {
 			ret = -EFAULT;
 			goto e_free;
@@ -2845,7 +2855,10 @@ static int sev_ioctl_do_get_id(struct sev_issue_cmd *argp)
 	ret = __sev_do_cmd_locked(SEV_CMD_GET_ID, data, &argp->error);
 	mutex_unlock(&sev_cmd_mutex);
 	if (!ret) {
-		if (copy_to_user((void __user *)argp->data, id_blob, data->len))
+		if (data->len > user_size)
+			ret = -EIO;
+		else if (copy_to_user((void __user *)argp->data, id_blob,
+				      data->len))
 			ret = -EFAULT;
 	}
 
@@ -2862,6 +2875,7 @@ static int sev_ioctl_do_pdh_export(struct sev_issue_cmd *argp, bool writable)
 	struct sev_data_pdh_cert_export data;
 	void __user *input_cert_chain_address;
 	void __user *input_pdh_cert_address;
+	u32 orig_pdh_len = 0, orig_cert_len = 0;
 	bool shutdown_required = false;
 	int ret;
 
@@ -2892,6 +2906,7 @@ static int sev_ioctl_do_pdh_export(struct sev_issue_cmd *argp, bool writable)
 	if (!pdh_blob)
 		return -ENOMEM;
 
+	orig_pdh_len = input.pdh_cert_len;
 	data.pdh_cert_address = __psp_pa(pdh_blob);
 	data.pdh_cert_len = input.pdh_cert_len;
 
@@ -2901,6 +2916,7 @@ static int sev_ioctl_do_pdh_export(struct sev_issue_cmd *argp, bool writable)
 		goto e_free_pdh;
 	}
 
+	orig_cert_len = input.cert_chain_len;
 	data.cert_chain_address = __psp_pa(cert_blob);
 	data.cert_chain_len = input.cert_chain_len;
 
@@ -2945,6 +2961,10 @@ static int sev_ioctl_do_pdh_export(struct sev_issue_cmd *argp, bool writable)
 		goto e_free_cert;
 
 	if (pdh_blob) {
+		if (input.pdh_cert_len > orig_pdh_len) {
+			ret = -EIO;
+			goto e_free_cert;
+		}
 		if (copy_to_user(input_pdh_cert_address,
 				 pdh_blob, input.pdh_cert_len)) {
 			ret = -EFAULT;
@@ -2953,8 +2973,10 @@ static int sev_ioctl_do_pdh_export(struct sev_issue_cmd *argp, bool writable)
 	}
 
 	if (cert_blob) {
-		if (copy_to_user(input_cert_chain_address,
-				 cert_blob, input.cert_chain_len))
+		if (input.cert_chain_len > orig_cert_len)
+			ret = -EIO;
+		else if (copy_to_user(input_cert_chain_address,
+				      cert_blob, input.cert_chain_len))
 			ret = -EFAULT;
 	}
 
-- 
2.56.1.987.g2ec0ab4260-goog

