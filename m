Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796124133;
	b=oqqqCphytf+vwqjSADTcyyGS5RDpCffkTG5SBvZxJCk8IoYlsTnyHq5DoJzROKvyjuGI
	 xMn+HAVYcEnzo50j5AYPq+7AIYWKdEw48PozM4kS+kewzAHj5axiWWrgp5L9poZXBTTVT
	 ewEpuCDVJa5H5NdUXhDsJQa66VaPg4timgEKw4vTIjMKETmV79JIGNLBkcjcpX/2znZLe
	 K3UH2J86MkfPD49QW4P//oLOrnkDjR8WzsAhKiI0ANhp/munECdlS/iHYVK6ieS9bHuZE
	 j9crVs/2tuGZ5vDBL+MJIosYpyhisZRbhQzJW8v7bpW4OUq2pmEPgDKbOKJxmwRvTmg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796124133;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 MIME-Version:X-Developer-Signature:X-Developer-Key:
	 Content-Transfer-Encoding;
	bh=5saVQ1i+xzeRoNpsGs1ckhPLKGUaOJRSXitSEJTNo3o=;
	b=VHaVc2QLddyK/VxMgPPSgVguYcunkZ8lSWsXvbjjCKRB20onkjzB5vDMVWH/e4Ziiajh
	 nBQr+5txPgylp22acGCFzBccN/Q1FMwwzZstdIwHLE11yxEvB46JDiNPdrVSWldWgit01
	 n+NSalzIw05NUPOFXMMpyGj1JOHUUp8UKmFulGSLFQXLnIRlLv4CC93y+ZccLyn1bbX3z
	 3vXheJdAi1eDgGASiKsEaFsqOF9/Sq35WCKzPZcfBb+B2kFut85rt91EOaeWQ16SslajO
	 OhgcTrjimYeSnFkl2irfhUTNwZLcvbXOmmibQFtTyAFngXjG84bLld2+uxh7OsreAPQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=FQhUV291;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id F0508606A31A
	for <linux-crypto@vger.kernel.org>; Tue,  1 Dec 2026 11:22:12 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=FQhUV291
Received: by smtp.kernel.org (Postfix) with ESMTPSA id ED5651F0089A;
	Tue,  1 Dec 2026 11:22:10 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796124132;
	bh=5saVQ1i+xzeRoNpsGs1ckhPLKGUaOJRSXitSEJTNo3o=;
	h=From:To:Cc:Subject:Date;
	b=FQhUV291J4yLz9Tts1vJM8wwo9lilE8y6SHVMb34xtKIvBtF1wpaISnt3CD2yQCM6
	 /uBy6CHOZR4kLOcaFU9jKh3kCsn+m1lmUNiRT0elaq05lioVXmAkEiKXC7YsrjyPFI
	 S5Z1jUnjRFLBanrkD94pmDAkadI6QxbfssTRpF+vET56LhW2ws0FDZePMBZZq1iRHO
	 bkNffPZu6l3R0xUYF0N7YU9E/7VDYZy583L0334D/vK76AcqwPYkAMdhkUOfycPNPg
	 bB7a/olAhqwoeRDkazBYbP5tt5p7QO3bjsmjhOrSuGcIgpRg+n5AQVSy7xOjgKixUL
	 QWz2BMUjASfmg==
From: Thorsten Blum <blum@kernel.org>
To: Thorsten Blum <blum@kernel.org>,
	Herbert Xu <herbert@gondor.apana.org.au>,
	"David S. Miller" <davem@davemloft.net>,
	Nicolas Ferre <nicolas.ferre@microchip.com>,
	Alexandre Belloni <alexandre.belloni@bootlin.com>,
	Claudiu Beznea <claudiu.beznea@tuxon.dev>
Cc: linux-crypto@vger.kernel.org,
	linux-arm-kernel@lists.infradead.org
Subject: [PATCH] crypto: atmel-ecc - use guards to release i2c_list_lock
Date: Tue,  1 Dec 2026 12:21:38 +0100
Message-ID: <20261201112137.1550383-2-blum@kernel.org>
X-Mailer: git-send-email 2.56.1
X-Mailing-List: linux-crypto@vger.kernel.org
List-Id: <linux-crypto.vger.kernel.org>
List-Post: <mailto:linux-crypto@vger.kernel.org>
List-Help: <mailto:linux-crypto+help@vger.kernel.org>
List-Subscribe: <mailto:linux-crypto+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-crypto+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-crypto+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
X-Developer-Signature: v=1; a=openpgp-sha256; l=2660; i=blum@kernel.org; h=from:subject; bh=NvgDeLoiro2PBIp/aIHHDuEdRAEl+LQUSOrqGo/MUyo=; b=owGbwMvMwCUWt7pQ4caZUj3G02pJDNl8aw9+vj5Zf6pI6qVJWr8098cbtq1QqzpvIvgx+9zCl 2d4N1T1d5SyMIhxMciKKbI8mPVjhm9pTeUmk4idMHNYmUCGMHBxCsBEbiUz/E+ZNd8i77bW24rr W7YZb3tQJa5lGVCj81F03d1LPErNJrkM/0xTOLXPmOx5/n/C4hMHlm36Oz25tlKwcH/rtYp5Ces N0zgA
X-Developer-Key: i=blum@kernel.org; a=openpgp; fpr=1D60735E8AEF3BE473B69D84733678FD8DFEEAD4
Content-Transfer-Encoding: 8bit

Use guard(spinlock) and scoped guards to release i2c_list_lock
automatically.

No functional change.

Signed-off-by: Thorsten Blum <blum@kernel.org>
---
 drivers/crypto/atmel-ecc.c | 25 +++++++++----------------
 1 file changed, 9 insertions(+), 16 deletions(-)

diff --git a/drivers/crypto/atmel-ecc.c b/drivers/crypto/atmel-ecc.c
index b538e818a26f..c6d14854128a 100644
--- a/drivers/crypto/atmel-ecc.c
+++ b/drivers/crypto/atmel-ecc.c
@@ -17,6 +17,7 @@
 #include <linux/of.h>
 #include <linux/scatterlist.h>
 #include <linux/slab.h>
+#include <linux/spinlock.h>
 #include <linux/workqueue.h>
 #include <crypto/internal/kpp.h>
 #include <crypto/ecdh.h>
@@ -194,12 +195,10 @@ static struct i2c_client *atmel_ecc_i2c_client_alloc(void)
 	int min_tfm_cnt = INT_MAX;
 	int tfm_cnt;
 
-	spin_lock(&driver_data.i2c_list_lock);
+	guard(spinlock)(&driver_data.i2c_list_lock);
 
-	if (list_empty(&driver_data.i2c_client_list)) {
-		spin_unlock(&driver_data.i2c_list_lock);
+	if (list_empty(&driver_data.i2c_client_list))
 		return ERR_PTR(-ENODEV);
-	}
 
 	list_for_each_entry(i2c_priv, &driver_data.i2c_client_list,
 			    i2c_client_list_node) {
@@ -217,8 +216,6 @@ static struct i2c_client *atmel_ecc_i2c_client_alloc(void)
 		client = min_i2c_priv->client;
 	}
 
-	spin_unlock(&driver_data.i2c_list_lock);
-
 	return client;
 }
 
@@ -299,16 +296,13 @@ static int atmel_ecc_probe(struct i2c_client *client)
 
 	i2c_priv = i2c_get_clientdata(client);
 
-	spin_lock(&driver_data.i2c_list_lock);
-	list_add_tail(&i2c_priv->i2c_client_list_node,
-		      &driver_data.i2c_client_list);
-	spin_unlock(&driver_data.i2c_list_lock);
+	scoped_guard(spinlock, &driver_data.i2c_list_lock)
+		list_add_tail(&i2c_priv->i2c_client_list_node, &driver_data.i2c_client_list);
 
 	ret = crypto_register_kpp(&atmel_ecdh_nist_p256);
 	if (ret) {
-		spin_lock(&driver_data.i2c_list_lock);
-		list_del(&i2c_priv->i2c_client_list_node);
-		spin_unlock(&driver_data.i2c_list_lock);
+		scoped_guard(spinlock, &driver_data.i2c_list_lock)
+			list_del(&i2c_priv->i2c_client_list_node);
 
 		dev_err(&client->dev, "%s alg registration failed\n",
 			atmel_ecdh_nist_p256.base.cra_driver_name);
@@ -339,9 +333,8 @@ static void atmel_ecc_remove(struct i2c_client *client)
 
 	crypto_unregister_kpp(&atmel_ecdh_nist_p256);
 
-	spin_lock(&driver_data.i2c_list_lock);
-	list_del(&i2c_priv->i2c_client_list_node);
-	spin_unlock(&driver_data.i2c_list_lock);
+	scoped_guard(spinlock, &driver_data.i2c_list_lock)
+		list_del(&i2c_priv->i2c_client_list_node);
 }
 
 static const struct of_device_id atmel_ecc_dt_ids[] = {
